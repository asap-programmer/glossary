import React, { useState, useEffect, useRef, useCallback } from 'react';
import axios from 'axios';
import { Network } from 'vis-network';
import { DataSet } from 'vis-data';

const API_URL = process.env.REACT_APP_API_URL || 'http://localhost:8000';

const CATEGORY_COLORS = {
  metrics: '#10b981',
  platforms: '#3b82f6',
  algorithms: '#f59e0b',
  concepts: '#8b5cf6',
  unknown: '#6b7280'
};

const CATEGORY_NAMES_RU = {
  metrics: 'Метрики',
  platforms: 'Платформы',
  algorithms: 'Алгоритмы',
  concepts: 'Концепции'
};

function App() {
  const [terms, setTerms] = useState([]);
  const [graphData, setGraphData] = useState({ nodes: [], edges: [] });
  const [categories, setCategories] = useState([]);
  const [selectedCategory, setSelectedCategory] = useState('');
  const [selectedPlatform, setSelectedPlatform] = useState('');
  const [searchQuery, setSearchQuery] = useState('');
  const [selectedNode, setSelectedNode] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  const networkRef = useRef(null);
  const containerRef = useRef(null);

  // Загрузка данных
  useEffect(() => {
    const fetchData = async () => {
      try {
        setLoading(true);
        const [termsRes, graphRes, categoriesRes] = await Promise.all([
          axios.get(`${API_URL}/api/v1/terms`),
          axios.get(`${API_URL}/api/v1/graph`),
          axios.get(`${API_URL}/api/v1/categories`)
        ]);
        setTerms(termsRes.data);
        setGraphData(graphRes.data);
        setCategories(categoriesRes.data);
        setError(null);
      } catch (err) {
        setError('Ошибка загрузки данных. Убедитесь, что API сервер запущен.');
        console.error(err);
      } finally {
        setLoading(false);
      }
    };
    fetchData();
  }, []);

  // Инициализация графа
  useEffect(() => {
    if (!containerRef.current || graphData.nodes.length === 0) return;

    const nodes = new DataSet(
      graphData.nodes.map(node => ({
        id: node.id,
        label: node.label,
        title: node.title,
        color: {
          background: CATEGORY_COLORS[node.group] || CATEGORY_COLORS.unknown,
          border: CATEGORY_COLORS[node.group] || CATEGORY_COLORS.unknown,
          highlight: {
            background: '#fff',
            border: CATEGORY_COLORS[node.group] || CATEGORY_COLORS.unknown
          }
        },
        font: { color: '#fff', size: 14 },
        group: node.group
      }))
    );

    const edges = new DataSet(
      graphData.edges.map((edge, idx) => ({
        id: idx,
        from: edge.from_node,
        to: edge.to_node,
        label: edge.label,
        title: edge.title,
        color: { color: 'rgba(255,255,255,0.3)', highlight: '#667eea' },
        font: { color: '#9ca3af', size: 10, strokeWidth: 0 },
        arrows: { to: { enabled: true, scaleFactor: 0.5 } }
      }))
    );

    const options = {
      nodes: {
        shape: 'dot',
        size: 20,
        borderWidth: 2
      },
      edges: {
        width: 1,
        smooth: { type: 'continuous' }
      },
      physics: {
        stabilization: { iterations: 100 },
        barnesHut: {
          gravitationalConstant: -3000,
          springLength: 150
        }
      },
      interaction: {
        hover: true,
        tooltipDelay: 200
      }
    };

    const network = new Network(containerRef.current, { nodes, edges }, options);
    networkRef.current = network;

    network.on('click', (params) => {
      if (params.nodes.length > 0) {
        const nodeId = params.nodes[0];
        const term = terms.find(t => t.id === nodeId);
        if (term) {
          setSelectedNode(term);
        }
      }
    });

    return () => {
      if (networkRef.current) {
        networkRef.current.destroy();
      }
    };
  }, [graphData, terms]);

  // Фильтрация графа по платформе
  const handlePlatformFilter = useCallback(async (platform) => {
    setSelectedPlatform(platform);
    try {
      const url = platform
        ? `${API_URL}/api/v1/graph?platform=${platform}`
        : `${API_URL}/api/v1/graph`;
      const res = await axios.get(url);
      setGraphData(res.data);
    } catch (err) {
      console.error('Error filtering graph:', err);
    }
  }, []);

  // Фильтрация списка терминов
  const filteredTerms = terms.filter(term => {
    const matchesCategory = !selectedCategory ||
      (term.category && term.category.name === selectedCategory);
    const matchesSearch = !searchQuery ||
      term.name.toLowerCase().includes(searchQuery.toLowerCase()) ||
      (term.name_ru && term.name_ru.toLowerCase().includes(searchQuery.toLowerCase())) ||
      (term.abbreviation && term.abbreviation.toLowerCase().includes(searchQuery.toLowerCase()));
    return matchesCategory && matchesSearch;
  });

  // Клик по термину в списке
  const handleTermClick = (term) => {
    setSelectedNode(term);
    if (networkRef.current) {
      networkRef.current.selectNodes([term.id]);
      networkRef.current.focus(term.id, {
        scale: 1.5,
        animation: true
      });
    }
  };

  // Получить платформы для фильтра
  const platforms = terms.filter(t => t.category && t.category.name === 'platforms');

  if (loading) {
    return (
      <div className="app">
        <div className="loading">Загрузка данных...</div>
      </div>
    );
  }

  if (error) {
    return (
      <div className="app">
        <div className="error">{error}</div>
      </div>
    );
  }

  return (
    <div className="app">
      <header className="header">
        <h1>Blockchain Metrics Graph</h1>
        <div>
          <span style={{ color: '#9ca3af', fontSize: '0.9rem' }}>
            {terms.length} терминов | {graphData.edges.length} связей
          </span>
        </div>
      </header>

      <main className="main-content">
        <aside className="sidebar">
          <div className="filter-section">
            <label className="filter-label">Поиск</label>
            <input
              type="text"
              className="search-input"
              placeholder="Поиск по названию..."
              value={searchQuery}
              onChange={(e) => setSearchQuery(e.target.value)}
            />
          </div>

          <div className="filter-section">
            <label className="filter-label">Категория</label>
            <select
              className="filter-select"
              value={selectedCategory}
              onChange={(e) => setSelectedCategory(e.target.value)}
            >
              <option value="">Все категории</option>
              {categories.map(cat => (
                <option key={cat.id} value={cat.name}>
                  {cat.name_ru}
                </option>
              ))}
            </select>
          </div>

          <div className="filter-section">
            <label className="filter-label">Фильтр графа по платформе</label>
            <select
              className="filter-select"
              value={selectedPlatform}
              onChange={(e) => handlePlatformFilter(e.target.value)}
            >
              <option value="">Все платформы</option>
              {platforms.map(p => (
                <option key={p.id} value={p.name}>
                  {p.name}
                </option>
              ))}
            </select>
          </div>

          <h2>Термины ({filteredTerms.length})</h2>
          <ul className="terms-list">
            {filteredTerms.map(term => (
              <li
                key={term.id}
                className={`term-item ${term.category?.name || ''}`}
                onClick={() => handleTermClick(term)}
              >
                <div className="term-name">
                  {term.name_ru || term.name}
                  {term.abbreviation && (
                    <span className="term-abbr">{term.abbreviation}</span>
                  )}
                </div>
                <div className="term-category">
                  {term.category ? CATEGORY_NAMES_RU[term.category.name] || term.category.name : ''}
                </div>
              </li>
            ))}
          </ul>
        </aside>

        <div className="graph-container">
          <div id="network-graph" ref={containerRef}></div>

          <div className={`info-panel ${selectedNode ? 'visible' : ''}`}>
            {selectedNode && (
              <>
                <button
                  className="close-btn"
                  onClick={() => setSelectedNode(null)}
                >
                  &times;
                </button>
                <h3>{selectedNode.name}</h3>
                {selectedNode.abbreviation && (
                  <span className="abbr">{selectedNode.abbreviation}</span>
                )}
                {selectedNode.name_ru && selectedNode.name_ru !== selectedNode.name && (
                  <p style={{ color: '#9ca3af', marginBottom: '0.5rem' }}>
                    {selectedNode.name_ru}
                  </p>
                )}
                <p className="definition">
                  {selectedNode.definition_ru || selectedNode.definition}
                </p>
              </>
            )}
          </div>

          <div className="legend">
            <h4>Легенда</h4>
            <div className="legend-item">
              <span className="legend-color metrics"></span>
              Метрики
            </div>
            <div className="legend-item">
              <span className="legend-color platforms"></span>
              Платформы
            </div>
            <div className="legend-item">
              <span className="legend-color algorithms"></span>
              Алгоритмы
            </div>
            <div className="legend-item">
              <span className="legend-color concepts"></span>
              Концепции
            </div>
          </div>
        </div>
      </main>
    </div>
  );
}

export default App;
