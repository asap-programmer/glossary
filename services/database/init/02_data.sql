-- Начальные данные для глоссария блокчейн-терминов

-- Категории
INSERT INTO categories (name, name_ru, description) VALUES
('metrics', 'Метрики производительности', 'Показатели для оценки производительности блокчейн-платформ'),
('platforms', 'Блокчейн-платформы', 'Распределённые платформы на основе технологии блокчейн'),
('algorithms', 'Консенсусные алгоритмы', 'Алгоритмы достижения консенсуса в распределённых системах'),
('concepts', 'Технические концепции', 'Фундаментальные концепции блокчейн-технологий');

-- Термины: Метрики производительности
INSERT INTO terms (name, name_ru, abbreviation, definition, definition_ru, category_id) VALUES
('Transactions Per Second', 'Транзакции в секунду', 'TPS',
 'The number of transactions a blockchain network can process per second. A key metric for measuring blockchain throughput.',
 'Количество транзакций, которое блокчейн-сеть может обработать за одну секунду. Ключевая метрика для измерения пропускной способности блокчейна.',
 (SELECT id FROM categories WHERE name = 'metrics')),

('Latency', 'Задержка', NULL,
 'The time delay between submitting a transaction and receiving confirmation. Lower latency indicates faster transaction processing.',
 'Временная задержка между отправкой транзакции и получением подтверждения. Меньшая задержка означает более быструю обработку транзакций.',
 (SELECT id FROM categories WHERE name = 'metrics')),

('Throughput', 'Пропускная способность', NULL,
 'The total amount of data or transactions that can be processed by a blockchain network in a given time period.',
 'Общий объём данных или транзакций, которые блокчейн-сеть может обработать за определённый период времени.',
 (SELECT id FROM categories WHERE name = 'metrics')),

('Finality Time', 'Время финализации', NULL,
 'The time required for a transaction to be considered irreversible and permanently recorded on the blockchain.',
 'Время, необходимое для того, чтобы транзакция считалась необратимой и была окончательно записана в блокчейн.',
 (SELECT id FROM categories WHERE name = 'metrics')),

('Block Time', 'Время блока', NULL,
 'The average time interval between the creation of consecutive blocks in a blockchain network.',
 'Средний временной интервал между созданием последовательных блоков в блокчейн-сети.',
 (SELECT id FROM categories WHERE name = 'metrics')),

('Gas Fee', 'Комиссия за газ', NULL,
 'The fee paid to process transactions on blockchain networks like Ethereum. Measured in units of computational effort.',
 'Комиссия за обработку транзакций в блокчейн-сетях типа Ethereum. Измеряется в единицах вычислительных усилий.',
 (SELECT id FROM categories WHERE name = 'metrics')),

('Network Capacity', 'Ёмкость сети', NULL,
 'The maximum amount of data or transactions a blockchain network can handle at any given time.',
 'Максимальный объём данных или транзакций, который блокчейн-сеть может обработать в любой момент времени.',
 (SELECT id FROM categories WHERE name = 'metrics')),

('Confirmation Time', 'Время подтверждения', NULL,
 'The time needed to confirm a transaction after it has been broadcast to the network.',
 'Время, необходимое для подтверждения транзакции после её отправки в сеть.',
 (SELECT id FROM categories WHERE name = 'metrics'));

-- Термины: Блокчейн-платформы
INSERT INTO terms (name, name_ru, abbreviation, definition, definition_ru, category_id) VALUES
('Ethereum', 'Эфириум', 'ETH',
 'A decentralized, open-source blockchain platform featuring smart contract functionality. Uses Proof of Stake consensus after The Merge.',
 'Децентрализованная блокчейн-платформа с открытым исходным кодом и поддержкой смарт-контрактов. Использует консенсус Proof of Stake после обновления The Merge.',
 (SELECT id FROM categories WHERE name = 'platforms')),

('Hyperledger Fabric', 'Hyperledger Fabric', NULL,
 'A permissioned blockchain framework designed for enterprise use cases. Supports modular architecture and pluggable components.',
 'Приватный блокчейн-фреймворк для корпоративного использования. Поддерживает модульную архитектуру и подключаемые компоненты.',
 (SELECT id FROM categories WHERE name = 'platforms')),

('Solana', 'Солана', 'SOL',
 'A high-performance blockchain platform using Proof of History consensus mechanism. Known for high TPS and low transaction costs.',
 'Высокопроизводительная блокчейн-платформа, использующая механизм консенсуса Proof of History. Известна высоким TPS и низкими комиссиями.',
 (SELECT id FROM categories WHERE name = 'platforms')),

('Polygon', 'Полигон', 'MATIC',
 'A Layer 2 scaling solution for Ethereum that provides faster and cheaper transactions while maintaining security.',
 'Решение второго уровня для масштабирования Ethereum, обеспечивающее более быстрые и дешёвые транзакции при сохранении безопасности.',
 (SELECT id FROM categories WHERE name = 'platforms')),

('Avalanche', 'Аваланш', 'AVAX',
 'A platform for launching decentralized applications using the Avalanche consensus protocol. Features subnet architecture.',
 'Платформа для запуска децентрализованных приложений с использованием протокола консенсуса Avalanche. Отличается архитектурой подсетей.',
 (SELECT id FROM categories WHERE name = 'platforms')),

('Cardano', 'Кардано', 'ADA',
 'A Proof of Stake blockchain platform built with a research-first approach. Uses the Ouroboros consensus algorithm.',
 'Блокчейн-платформа Proof of Stake, построенная с научным подходом. Использует алгоритм консенсуса Ouroboros.',
 (SELECT id FROM categories WHERE name = 'platforms')),

('Polkadot', 'Полкадот', 'DOT',
 'A heterogeneous multi-chain protocol enabling cross-chain transfers and interoperability through parachains.',
 'Гетерогенный мультичейн-протокол, обеспечивающий кросс-чейн переводы и взаимодействие через парачейны.',
 (SELECT id FROM categories WHERE name = 'platforms')),

('BNB Chain', 'BNB Chain', 'BNB',
 'A blockchain platform by Binance using DPoS consensus. EVM-compatible with focus on DeFi applications.',
 'Блокчейн-платформа от Binance с консенсусом DPoS. Совместима с EVM и ориентирована на DeFi-приложения.',
 (SELECT id FROM categories WHERE name = 'platforms'));

-- Термины: Консенсусные алгоритмы
INSERT INTO terms (name, name_ru, abbreviation, definition, definition_ru, category_id) VALUES
('Proof of Work', 'Доказательство работы', 'PoW',
 'A consensus mechanism requiring computational effort to validate transactions. Miners solve cryptographic puzzles to add blocks.',
 'Механизм консенсуса, требующий вычислительных усилий для валидации транзакций. Майнеры решают криптографические задачи для добавления блоков.',
 (SELECT id FROM categories WHERE name = 'algorithms')),

('Proof of Stake', 'Доказательство доли', 'PoS',
 'A consensus mechanism where validators are selected based on their staked cryptocurrency holdings.',
 'Механизм консенсуса, где валидаторы выбираются на основе количества заблокированной криптовалюты.',
 (SELECT id FROM categories WHERE name = 'algorithms')),

('Delegated Proof of Stake', 'Делегированное доказательство доли', 'DPoS',
 'A variation of PoS where token holders vote for delegates who validate transactions on their behalf.',
 'Вариация PoS, где держатели токенов голосуют за делегатов, которые валидируют транзакции от их имени.',
 (SELECT id FROM categories WHERE name = 'algorithms')),

('Practical Byzantine Fault Tolerance', 'Практическая византийская отказоустойчивость', 'PBFT',
 'A consensus algorithm designed to work in asynchronous systems with malicious nodes. Requires 2/3 honest nodes.',
 'Алгоритм консенсуса для работы в асинхронных системах с вредоносными узлами. Требует 2/3 честных узлов.',
 (SELECT id FROM categories WHERE name = 'algorithms')),

('Raft', 'Raft', NULL,
 'A consensus algorithm designed for managing replicated logs in distributed systems. Used in permissioned blockchains.',
 'Алгоритм консенсуса для управления реплицированными журналами в распределённых системах. Используется в приватных блокчейнах.',
 (SELECT id FROM categories WHERE name = 'algorithms')),

('Proof of History', 'Доказательство истории', 'PoH',
 'A consensus mechanism that creates a historical record proving events occurred at specific times. Used by Solana.',
 'Механизм консенсуса, создающий историческую запись, подтверждающую события в определённое время. Используется в Solana.',
 (SELECT id FROM categories WHERE name = 'algorithms')),

('Proof of Authority', 'Доказательство полномочий', 'PoA',
 'A consensus mechanism where transactions are validated by approved accounts known as validators.',
 'Механизм консенсуса, где транзакции валидируются одобренными аккаунтами, известными как валидаторы.',
 (SELECT id FROM categories WHERE name = 'algorithms'));

-- Термины: Технические концепции
INSERT INTO terms (name, name_ru, abbreviation, definition, definition_ru, category_id) VALUES
('Smart Contract', 'Смарт-контракт', NULL,
 'Self-executing programs stored on a blockchain that automatically enforce agreements when conditions are met.',
 'Самоисполняющиеся программы, хранящиеся в блокчейне, которые автоматически выполняют соглашения при выполнении условий.',
 (SELECT id FROM categories WHERE name = 'concepts')),

('Layer 1', 'Первый уровень', 'L1',
 'The base blockchain architecture that processes and finalizes transactions on its own network.',
 'Базовая архитектура блокчейна, которая обрабатывает и финализирует транзакции в собственной сети.',
 (SELECT id FROM categories WHERE name = 'concepts')),

('Layer 2', 'Второй уровень', 'L2',
 'Secondary protocols built on top of Layer 1 blockchains to improve scalability and reduce costs.',
 'Вторичные протоколы, построенные поверх блокчейнов первого уровня для улучшения масштабируемости и снижения затрат.',
 (SELECT id FROM categories WHERE name = 'concepts')),

('Sharding', 'Шардинг', NULL,
 'A technique for horizontally partitioning blockchain data across multiple nodes to improve scalability.',
 'Техника горизонтального разделения данных блокчейна между несколькими узлами для улучшения масштабируемости.',
 (SELECT id FROM categories WHERE name = 'concepts')),

('Validator', 'Валидатор', NULL,
 'A node responsible for verifying transactions and maintaining the blockchain in PoS and similar systems.',
 'Узел, отвечающий за проверку транзакций и поддержание блокчейна в системах PoS и подобных.',
 (SELECT id FROM categories WHERE name = 'concepts')),

('Node', 'Узел', NULL,
 'A computer that participates in the blockchain network by maintaining a copy of the ledger.',
 'Компьютер, участвующий в блокчейн-сети путём хранения копии реестра.',
 (SELECT id FROM categories WHERE name = 'concepts')),

('Mempool', 'Мемпул', NULL,
 'A waiting area for unconfirmed transactions before they are included in a block.',
 'Область ожидания для неподтверждённых транзакций перед их включением в блок.',
 (SELECT id FROM categories WHERE name = 'concepts')),

('Fork', 'Форк', NULL,
 'A change to the blockchain protocol that can be either backward-compatible (soft fork) or not (hard fork).',
 'Изменение протокола блокчейна, которое может быть обратно совместимым (софт-форк) или нет (хард-форк).',
 (SELECT id FROM categories WHERE name = 'concepts'));

-- Связи между терминами (платформа -> алгоритм консенсуса)
INSERT INTO relationships (source_term_id, target_term_id, relationship_type, description) VALUES
((SELECT id FROM terms WHERE name = 'Ethereum'), (SELECT id FROM terms WHERE name = 'Proof of Stake'), 'uses_consensus', 'Ethereum использует PoS после The Merge'),
((SELECT id FROM terms WHERE name = 'Hyperledger Fabric'), (SELECT id FROM terms WHERE name = 'Raft'), 'uses_consensus', 'Hyperledger Fabric использует Raft для ordering service'),
((SELECT id FROM terms WHERE name = 'Hyperledger Fabric'), (SELECT id FROM terms WHERE name = 'Practical Byzantine Fault Tolerance'), 'uses_consensus', 'Hyperledger Fabric поддерживает PBFT'),
((SELECT id FROM terms WHERE name = 'Solana'), (SELECT id FROM terms WHERE name = 'Proof of History'), 'uses_consensus', 'Solana использует PoH в сочетании с PoS'),
((SELECT id FROM terms WHERE name = 'Solana'), (SELECT id FROM terms WHERE name = 'Proof of Stake'), 'uses_consensus', 'Solana использует Tower BFT на основе PoS'),
((SELECT id FROM terms WHERE name = 'Cardano'), (SELECT id FROM terms WHERE name = 'Proof of Stake'), 'uses_consensus', 'Cardano использует Ouroboros PoS'),
((SELECT id FROM terms WHERE name = 'BNB Chain'), (SELECT id FROM terms WHERE name = 'Delegated Proof of Stake'), 'uses_consensus', 'BNB Chain использует DPoS'),
((SELECT id FROM terms WHERE name = 'Avalanche'), (SELECT id FROM terms WHERE name = 'Proof of Stake'), 'uses_consensus', 'Avalanche использует Avalanche консенсус на основе PoS');

-- Связи платформа -> метрики (характерные показатели)
INSERT INTO relationships (source_term_id, target_term_id, relationship_type, description) VALUES
((SELECT id FROM terms WHERE name = 'Solana'), (SELECT id FROM terms WHERE name = 'Transactions Per Second'), 'high_performance', 'Solana известна высоким TPS (до 65000)'),
((SELECT id FROM terms WHERE name = 'Ethereum'), (SELECT id FROM terms WHERE name = 'Gas Fee'), 'key_metric', 'Gas Fee - основная метрика стоимости в Ethereum'),
((SELECT id FROM terms WHERE name = 'Polygon'), (SELECT id FROM terms WHERE name = 'Latency'), 'low_value', 'Polygon обеспечивает низкую задержку как L2 решение'),
((SELECT id FROM terms WHERE name = 'Avalanche'), (SELECT id FROM terms WHERE name = 'Finality Time'), 'fast_finality', 'Avalanche обеспечивает быструю финализацию (<2 сек)');

-- Связи платформа -> концепции
INSERT INTO relationships (source_term_id, target_term_id, relationship_type, description) VALUES
((SELECT id FROM terms WHERE name = 'Ethereum'), (SELECT id FROM terms WHERE name = 'Smart Contract'), 'supports', 'Ethereum - пионер смарт-контрактов'),
((SELECT id FROM terms WHERE name = 'Ethereum'), (SELECT id FROM terms WHERE name = 'Sharding'), 'implements', 'Ethereum внедряет шардинг для масштабирования'),
((SELECT id FROM terms WHERE name = 'Polygon'), (SELECT id FROM terms WHERE name = 'Layer 2'), 'is_type', 'Polygon - решение Layer 2'),
((SELECT id FROM terms WHERE name = 'Ethereum'), (SELECT id FROM terms WHERE name = 'Layer 1'), 'is_type', 'Ethereum - блокчейн Layer 1'),
((SELECT id FROM terms WHERE name = 'Polkadot'), (SELECT id FROM terms WHERE name = 'Sharding'), 'implements', 'Polkadot использует шардинг через парачейны');
