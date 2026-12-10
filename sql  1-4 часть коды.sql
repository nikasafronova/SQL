-- ЧАСТЬ 1. СОЗДАНИЕ СТРУКТУРЫ БД

CREATE DATABASE IF NOT EXISTS finance_db;
USE finance_db;

CREATE TABLE industries (
    industry_id INT PRIMARY KEY,
    industry_name VARCHAR(100) NOT NULL
);

CREATE TABLE locations (
    location_id INT PRIMARY KEY AUTO_INCREMENT,
    city_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE companies (
    company_id INT PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    inn VARCHAR(12) NOT NULL UNIQUE,
    foundation_year INT,
    headquarters VARCHAR(100),
    industry_id INT NOT NULL,
    location_id INT,
    FOREIGN KEY (industry_id) REFERENCES industries(industry_id),
    FOREIGN KEY (location_id) REFERENCES locations(location_id)
);

CREATE TABLE managers (
    manager_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(150) NOT NULL,
    position VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    company_id INT NOT NULL,
    FOREIGN KEY (company_id) REFERENCES companies(company_id) ON DELETE CASCADE
);

CREATE TABLE financial_indicators (
    company_id INT NOT NULL,
    report_year INT NOT NULL,
    roa DECIMAL(8,2),
    ros DECIMAL(8,2),
    roe DECIMAL(8,2),
    asset_turnover DECIMAL(8,2),
    debt_eq DECIMAL(8,2),
    revenue DECIMAL(15,2),
    profit DECIMAL(15,2),
    PRIMARY KEY (company_id, report_year),
    FOREIGN KEY (company_id) REFERENCES companies(company_id) ON DELETE CASCADE
);

CREATE TABLE system_users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    role_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

-- ВСТАВКА ДАННЫХ

INSERT INTO industries VALUES 
(1, 'Нефтегаз'), (2, 'Банковский сектор'), (3, 'Металлургия'), 
(4, 'Автомобилестроение'), (5, 'Химическая промышленность'), (6, 'Телекоммуникации');

INSERT INTO locations (city_name) VALUES 
('Москва'), ('Санкт-Петербург'), ('Норильск'), ('Набережные Челны'), ('Великий Новгород'), ('Казань'), ('Екатеринбург');

INSERT INTO companies (company_id, company_name, inn, foundation_year, headquarters, industry_id, location_id) VALUES 
(1, 'ПАО Газпром', '7736050003', 1989, 'Москва', 1, 1),
(2, 'ПАО Сбербанк', '7707083893', 1841, 'Москва', 2, 1),
(3, 'ПАО Норникель', '8401005730', 1993, 'Норильск', 3, 3),
(4, 'ПАО КАМАЗ', '1650032058', 1969, 'Набережные Челны', 4, 4),
(5, 'ПАО Роснефть', '7706107510', 1993, 'Москва', 1, 1),
(6, 'ПАО Лукойл', '7708004767', 1991, 'Москва', 1, 1),
(7, 'ПАО МТС', '7740000076', 1993, 'Москва', 6, 1),
(8, 'ПАО Ростелеком', '7707049388', 1993, 'Москва', 6, 1),
(9, 'ПАО Акрон', '5321019764', 1961, 'Великий Новгород', 5, 5),
(10, 'ПАО ФосАгро', '7722035361', 2001, 'Москва', 5, 1);

INSERT INTO managers (full_name, position, phone, company_id) VALUES 
('Иванов Иван Иванович', 'Генеральный директор', '+7(495)111-11-11', 1),
('Петров Петр Петрович', 'Финансовый директор', '+7(495)222-22-22', 1),
('Сидорова Анна Сергеевна', 'Председатель правления', '+7(495)333-33-33', 2),
('Смирнов Алексей Владимирович', 'Директор по развитию', '+7(495)444-44-44', 2),
('Кузнецов Дмитрий Олегович', 'Финансовый аналитик', '+7(495)555-55-55', 3),
('Васильев Сергей Николаевич', 'Генеральный директор', '+7(855)666-66-66', 4),
('Михайлов Андрей Викторович', 'Коммерческий директор', '+7(495)777-77-77', 5),
('Федорова Елена Дмитриевна', 'Главный бухгалтер', '+7(495)888-88-88', 6);

INSERT INTO financial_indicators VALUES 
(1, 2022, 5.3, 10.5, 12.1, 0.5, 1.2, 11673000, 1226000),
(1, 2023, 4.8, 10.5, 11.5, 0.4, 1.3, 10500000, 1100000),
(2, 2022, 3.0, 26.7, 15.0, 0.1, 0.8, 4500000, 1200000),
(2, 2023, 3.1, 27.0, 15.5, 0.1, 0.9, 4800000, 1300000),
(3, 2022, 12.0, 25.0, 20.0, 0.5, 0.5, 1200000, 300000),
(3, 2023, 11.5, 24.3, 19.5, 0.4, 0.6, 1150000, 280000),
(4, 2022, 1.7, 3.3, 3.0, 0.5, 2.5, 150000, 5000),
(4, 2023, 1.9, 3.7, 3.2, 0.5, 2.4, 160000, 6000),
(5, 2022, 5.3, 11.2, 13.2, 0.5, 1.1, 8500000, 950000),
(5, 2023, 5.3, 11.1, 13.3, 0.5, 1.0, 8800000, 980000),
(6, 2022, 5.0, 10.2, 12.5, 0.5, 0.9, 7800000, 800000),
(6, 2023, 5.2, 10.5, 12.8, 0.5, 0.9, 8100000, 850000),
(7, 2022, 4.6, 8.5, 10.2, 0.6, 1.5, 650000, 55000),
(7, 2023, 4.6, 8.5, 10.3, 0.5, 1.4, 680000, 58000),
(8, 2022, 3.8, 7.2, 9.5, 0.5, 1.4, 580000, 42000),
(8, 2023, 3.9, 7.5, 9.8, 0.5, 1.3, 600000, 45000),
(9, 2022, 7.8, 15.9, 15.5, 0.5, 0.7, 220000, 35000),
(9, 2023, 8.1, 15.8, 16.0, 0.5, 0.7, 240000, 38000),
(10, 2022, 9.2, 15.5, 17.0, 0.6, 0.6, 310000, 48000),
(10, 2023, 9.6, 15.7, 17.5, 0.6, 0.6, 330000, 52000);

INSERT INTO system_users (username, role_name, email) VALUES 
('analyst_ivan', 'Аналитик', 'ivan@finance.ru'),
('investor_petr', 'Инвестор', 'petr@mail.ru'),
('manager_svetlana', 'Менеджер', 'sveta@company.ru'),
('admin_db', 'Администратор БД', 'admin@finance.ru'),
('analyst_olga', 'Аналитик', 'olga@finance.ru'),
('investor_max', 'Инвестор', 'max@mail.ru');

ALTER TABLE companies ADD COLUMN description TEXT;

UPDATE companies SET headquarters = 'Санкт-Петербург' WHERE company_id = 6;

DELETE FROM managers WHERE manager_id = 8;

CREATE USER 'analyst'@'localhost' IDENTIFIED BY 'Analyst123!';
GRANT SELECT, INSERT, UPDATE ON finance_db.* TO 'analyst'@'localhost';

CREATE USER 'investor'@'localhost' IDENTIFIED BY 'Investor123!';
GRANT SELECT ON finance_db.* TO 'investor'@'localhost';

CREATE USER 'manager'@'localhost' IDENTIFIED BY 'Manager123!';
GRANT SELECT ON finance_db.* TO 'manager'@'localhost';

CREATE USER 'admin_db'@'localhost' IDENTIFIED BY 'Admin123!';
GRANT ALL PRIVILEGES ON finance_db.* TO 'admin_db'@'localhost';

FLUSH PRIVILEGES;

DESCRIBE industries;
DESCRIBE locations;
DESCRIBE companies;
DESCRIBE managers;
DESCRIBE financial_indicators;
DESCRIBE system_users;


-- ЧАСТЬ 2. ЗАПРОСЫ

-- 1. Неявное соединение (WHERE + ORDER BY)
SELECT c.company_name, i.industry_name, f.revenue
FROM companies c, industries i, financial_indicators f
WHERE c.company_id = f.company_id 
  AND c.industry_id = i.industry_id
  AND f.revenue > 5000000
ORDER BY f.revenue DESC;

-- 2. Явное соединение (JOIN)
SELECT c.company_name, m.full_name, m.position
FROM companies c
JOIN managers m ON c.company_id = m.company_id;

-- 3. Агрегация (SUM, AVG, COUNT, MAX, MIN)
SELECT 
    SUM(revenue) AS total_revenue,
    AVG(profit) AS avg_profit,
    COUNT(company_id) AS total_companies,
    MAX(roa) AS max_roa,
    MIN(roa) AS min_roa
FROM financial_indicators;

-- 4. Группировка (GROUP BY) и фильтрация (HAVING)
SELECT i.industry_name, AVG(f.revenue) AS avg_revenue
FROM industries i
JOIN companies c ON i.industry_id = c.industry_id
JOIN financial_indicators f ON c.company_id = f.company_id
GROUP BY i.industry_name
HAVING AVG(f.revenue) > 2000000;

-- 5. Вложенные подзапросы (IN, ALL)
SELECT company_name 
FROM companies 
WHERE company_id IN (
    SELECT company_id 
    FROM financial_indicators 
    WHERE revenue > (SELECT AVG(revenue) FROM financial_indicators)
);

SELECT company_name 
FROM companies 
WHERE company_id IN (
    SELECT company_id 
    FROM financial_indicators 
    WHERE roa > ALL (
        SELECT roa 
        FROM financial_indicators 
        WHERE company_id IN (SELECT company_id FROM companies WHERE industry_id = 1)
    )
);

-- 6. Функции управления потоком (CASE)
SELECT 
    c.company_name,
    f.revenue,
    CASE 
        WHEN f.revenue > 10000000 THEN 'Крупная'
        WHEN f.revenue BETWEEN 1000000 AND 10000000 THEN 'Средняя'
        ELSE 'Малая'
    END AS company_size
FROM companies c
JOIN financial_indicators f ON c.company_id = f.company_id;

-- 7. Представление (VIEW) и WITH
CREATE VIEW top_companies AS
SELECT c.company_name, i.industry_name, f.revenue
FROM companies c
JOIN industries i ON c.industry_id = i.industry_id
JOIN financial_indicators f ON c.company_id = f.company_id
WHERE f.revenue > 5000000;

SELECT * FROM top_companies;

WITH avg_revenue_by_industry AS (
    SELECT i.industry_name, AVG(f.revenue) AS avg_rev
    FROM industries i
    JOIN companies c ON i.industry_id = c.industry_id
    JOIN financial_indicators f ON c.company_id = f.company_id
    GROUP BY i.industry_name
)
SELECT * FROM avg_revenue_by_industry WHERE avg_rev > 2000000;

-- 8. EXPLAIN и индексы
EXPLAIN SELECT * FROM companies WHERE industry_id = 1;
CREATE INDEX idx_industry ON companies(industry_id);
CREATE INDEX idx_year ON financial_indicators(report_year);

-- 9. Транзакции
START TRANSACTION;
INSERT INTO companies (company_id, company_name, inn, foundation_year, headquarters, industry_id, location_id) 
VALUES (12, 'ПАО Тест2', '1234567891', 2020, 'Москва', 1, 1);
INSERT INTO financial_indicators (company_id, report_year, roa, ros, roe, asset_turnover, debt_eq, revenue, profit) 
VALUES (12, 2024, 10.5, 5.0, 15.0, 1.0, 0.5, 1000000, 100000);
COMMIT;

-- 10. PREPARE / EXECUTE / DEALLOCATE
PREPARE get_company_data FROM 'SELECT company_name, inn FROM companies WHERE company_id = ?';
SET @id = 1;
EXECUTE get_company_data USING @id;
DEALLOCATE PREPARE get_company_data;
-- ==========================================
-- ЧАСТЬ 3. ПРОЦЕДУРНЫЕ РАСШИРЕНИЯ SQL
-- ==========================================

-- 1. СОЗДАНИЕ ТАБЛИЦЫ 
CREATE TABLE IF NOT EXISTS Stats_Table (
    stat_id INT AUTO_INCREMENT PRIMARY KEY,
    log_date DATETIME NOT NULL,
    avg_revenue DECIMAL(15,2),
    sum_revenue DECIMAL(15,2),
    max_profit DECIMAL(15,2),
    min_profit DECIMAL(15,2)
);

-- ==========================================
-- ПРОЦЕДУРЫ (PROCEDURE) = сохраненный набор команд
-- ==========================================
--удаляем старые данные (таблицу) чтобы создать новую
DROP PROCEDURE IF EXISTS sp_RevenueStats;
DELIMITER //

CREATE PROCEDURE sp_RevenueStats()
BEGIN
    DECLARE v_avg DECIMAL(15,2);
    DECLARE v_sum DECIMAL(15,2);
    
    SELECT AVG(revenue), SUM(revenue) INTO v_avg, v_sum FROM financial_indicators;
    
    INSERT INTO Stats_Table (log_date, avg_revenue, sum_revenue) 
    VALUES (NOW(), v_avg, v_sum);
END //

DELIMITER ;

-- Вызов: CALL sp_RevenueStats(); SELECT * FROM Stats_Table;

DROP PROCEDURE IF EXISTS sp_ProfitStats;
DELIMITER //

CREATE PROCEDURE sp_ProfitStats()
BEGIN
    DECLARE v_max DECIMAL(15,2);
    DECLARE v_min DECIMAL(15,2);
    
    SELECT MAX(profit), MIN(profit) INTO v_max, v_min FROM financial_indicators;
    
    INSERT INTO Stats_Table (log_date, max_profit, min_profit) 
    VALUES (NOW(), v_max, v_min);
END //

DELIMITER ;

-- Вызов: CALL sp_ProfitStats(); SELECT * FROM Stats_Table;


-- ФУНКЦИИ = возвращает одно значение


DROP FUNCTION IF EXISTS fn_CountByCondition;
DELIMITER //
--выдает кол-во компаний в нефтегазе
CREATE FUNCTION fn_CountByCondition(p_industry_id INT) 
RETURNS INT
DETERMINISTIC 
-- при одинаковых входных данных функция всегда вернет одинаковый результат
BEGIN
    --локальная перемнная для результата
    DECLARE v_count INT; 
    --считает кол-во компаний, у которых номер отрасли совпадает с тем, что я передала 
    SELECT COUNT(*) INTO v_count 
    FROM companies 
    WHERE industry_id = p_industry_id;
    
    RETURN v_count;
END //

DELIMITER ;

-- Вызов: SELECT fn_CountByCondition(1) AS 'Компаний в Нефтегазе';

DROP FUNCTION IF EXISTS fn_CountManagers;
DELIMITER //

CREATE FUNCTION fn_CountManagers(p_company_id INT) 
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE v_count INT;
    
    SELECT COUNT(*) INTO v_count 
    FROM managers 
    WHERE company_id = p_company_id;
    
    RETURN v_count;
END //

DELIMITER ;

-- Вызов: SELECT fn_CountManagers(1) AS 'Менеджеров у Газпрома';


-- ТРИГГЕРЫ (TRIGGER) = срабатыевает сам, когда происходит какое-то событие (п: добавление новой записи в таблицу)


-- 1. Сначала создаем таблицу для счетчика
CREATE TABLE IF NOT EXISTS Company_Stats (
    stat_name VARCHAR(50) PRIMARY KEY,
    stat_value INT
);

-- 2. Заполняем начальным значением
INSERT INTO Company_Stats (stat_name, stat_value) 
SELECT 'total_managers', COUNT(*) FROM managers;

-- 3. Триггер после добавления новой строки
DROP TRIGGER IF EXISTS trg_AfterInsertManager;
DELIMITER //

CREATE TRIGGER trg_AfterInsertManager
AFTER INSERT ON managers
-- триггер будет срабатывать на каждую новую строку 
FOR EACH ROW
BEGIN
    UPDATE Company_Stats 
    SET stat_value = stat_value + 1 
    WHERE stat_name = 'total_managers';
END //

DELIMITER ;

-- 4. Триггер на удаление
DROP TRIGGER IF EXISTS trg_AfterDeleteManager;
DELIMITER //

CREATE TRIGGER trg_AfterDeleteManager
AFTER DELETE ON managers
FOR EACH ROW
BEGIN
    UPDATE Company_Stats 
    SET stat_value = stat_value - 1 
    WHERE stat_name = 'total_managers';
END //

DELIMITER ;

-- Проверка триггеров:
-- INSERT INTO managers (full_name, position, company_id) VALUES ('Тест', 'Директор', 1);
-- SELECT * FROM Company_Stats;
-- DELETE FROM managers WHERE full_name = 'Тест';


-- КУРСОРЫ (CURSOR) = способ обработать строки из таблицы по одной в цикле. Позволяет взять перую строку, сделать действие и взять другую строку.


-- 1. Создаем таблицу 
CREATE TABLE IF NOT EXISTS Companies_Backup (
    company_id INT PRIMARY KEY,63
    company_name VARCHAR(150),
    inn VARCHAR(12)
);

-- 2. Процедура с курсором
DROP PROCEDURE IF EXISTS sp_BackupCompanies;
DELIMITER //

CREATE PROCEDURE sp_BackupCompanies()
BEGIN
    DECLARE v_id INT;
    DECLARE v_name VARCHAR(150);
    DECLARE v_inn VARCHAR(12);
    DECLARE done INT DEFAULT FALSE;
    -- берем данные из таблицы компании и перебираем по одной строке
    DECLARE cur CURSOR FOR 
        SELECT company_id, company_name, inn FROM companies;
    -- когда дойдет до конца
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
   --открываем курсор для перебора
    OPEN cur;
    --цикл запускается
    read_loop: LOOP
        FETCH cur INTO v_id, v_name, v_inn;
        
        IF done THEN
            LEAVE read_loop;
        END IF;
        --если строки есть, вставляем в таблицу-копию
        INSERT INTO Companies_Backup (company_id, company_name, inn) 
        VALUES (v_id, v_name, v_inn);
    END LOOP;
    
    CLOSE cur;
END //

DELIMITER ;

-- Вызов: CALL sp_BackupCompanies(); SELECT * FROM Companies_Backup;

-- ЧАСТЬ 4. АНАЛИТИКА ДАННЫХ


-- 1. Создание таблицы для импорта ("грязные" данные - с ошибками)
CREATE TABLE IF NOT EXISTS raw_import (
    id INT AUTO_INCREMENT PRIMARY KEY,
    comp_name VARCHAR(150),
    ind_name VARCHAR(100),
    rev_str VARCHAR(50),
    prof_str VARCHAR(50),
    report_dt VARCHAR(50),
    roa_val DECIMAL(8,2)
);

-- 2. Загрузка данных (имитация LOAD DATA)
-- В данных специально оставлены ошибки для демонстрации очистки:
-- дубликат Газпрома, пропуск (NULL) у КАМАЗа, выброс (ПАО Выброс)
INSERT INTO raw_import (comp_name, ind_name, rev_str, prof_str, report_dt, roa_val) VALUES
('ПАО Газпром', 'Нефтегаз', '11 673 000', '1 226 000', '2022-01-01', 5.30),
('ПАО Газпром', 'Нефтегаз', '11 673 000', '1 226 000', '2022-01-01', 5.30), -- Дубликат
('ПАО Сбербанк', 'Банковский', '4 500 000', '1 200 000', '2022-01-01', 3.00),
('ПАО Норникель', 'Металлургия', '1 200 000', '300 000', '2022-01-01', 12.00),
('ПАО КАМАЗ', 'Автомобилестроение', NULL, '5 000', '2022-01-01', 1.70), -- Пропуск
('ПАО Роснефть', 'Нефтегаз', '8 500 000', '950 000', '2022-01-01', 5.30),
('ПАО Лукойл', 'Нефтегаз', '7 800 000', '800 000', '2022-01-01', 5.00),
('ПАО МТС', 'Телеком', '650 000', '55 000', '2022-01-01', 4.60),
('ПАО Ростелеком', 'Телеком', '580 000', '42 000', '2022-01-01', 3.80),
('ПАО Акрон', 'Химическая', '220 000', '35 000', '2022-01-01', 7.80),
('ПАО ФосАгро', 'Химическая', '310 000', '48 000', '2022-01-01', 9.20),
('ПАО Газпром', 'Нефтегаз', '10 500 000', '1 100 000', '2023-01-01', 4.80),
('ПАО Сбербанк', 'Банковский', '4 800 000', '1 300 000', '2023-01-01', 3.10),
('ПАО Норникель', 'Металлургия', '1 150 000', '280 000', '2023-01-01', 11.50),
('ПАО КАМАЗ', 'Автомобилестроение', '160 000', '6 000', '2023-01-01', 1.90),
('ПАО Роснефть', 'Нефтегаз', '8 800 000', '980 000', '2023-01-01', 5.30),
('ПАО Лукойл', 'Нефтегаз', '8 100 000', '850 000', '2023-01-01', 5.20),
('ПАО МТС', 'Телеком', '680 000', '58 000', '2023-01-01', 4.60),
('ПАО Ростелеком', 'Телеком', '600 000', '45 000', '2023-01-01', 3.90),
('ПАО Акрон', 'Химическая', '240 000', '38 000', '2023-01-01', 8.10),
('ПАО ФосАгро', 'Химическая', '330 000', '52 000', '2023-01-01', 9.60),
('ПАО Тест', 'Нефтегаз', '1 000 000', '100 000', '2024-01-01', 10.50),
('ПАО Выброс', 'Нефтегаз', '1 000 000 000', '10 000', '2024-01-01', 99.99); -- Выброс

-- ОЧИСТКА И АНАЛИЗ


-- 3. Пропуски (COALESCE и IS NULL)
SELECT comp_name, rev_str FROM raw_import WHERE rev_str IS NULL; 
--заменяем пропуски на 0
SELECT comp_name, COALESCE(rev_str, '0') AS revenue_fixed FROM raw_import;

-- 4. Дубликаты (GROUP BY + HAVING)
SELECT comp_name, ind_name, rev_str, report_dt, COUNT(*) as cnt
FROM raw_import
GROUP BY comp_name, ind_name, rev_str, report_dt
--оставляем только те, где кол-во строк больше одной
HAVING COUNT(*) > 1;

-- 5. Унификация данных через CASE
-- Приводим разные написания отраслей к единому виду, чтобы при групппировке не сичтались разными отраслями.
SELECT 
    comp_name,
    ind_name AS original_industry,
    CASE 
        WHEN ind_name IN ('Нефтегаз', 'нефтегаз', 'Нефть') THEN 'Нефтегаз'
        WHEN ind_name IN ('Банковский', 'Банк') THEN 'Банковский сектор'
        ELSE ind_name 
    END AS unified_industry
FROM raw_import;

-- 6. Преобразование типов (CONVERT, REPLACE, STR_TO_DATE) = из текста в числа и даты
-- Проверяем работу на переменной
SET @clean_rev = (SELECT CONVERT(REPLACE('11 673 000', ' ', ''), DECIMAL(15,2)));
SELECT @clean_rev;

-- Создаем чистую таблицу
DROP TABLE IF EXISTS clean_data;
CREATE TABLE clean_data AS
SELECT 
    id,
    TRIM(comp_name) AS company_name,
    CASE 
        WHEN ind_name IN ('Нефтегаз', 'нефтегаз') THEN 'Нефтегаз'
        WHEN ind_name IN ('Банковский', 'Банк') THEN 'Банковский сектор'
        ELSE ind_name 
    END AS industry_name,
    CONVERT(REPLACE(rev_str, ' ', ''), DECIMAL(15,2)) AS revenue,
    CONVERT(REPLACE(prof_str, ' ', ''), DECIMAL(15,2)) AS profit,
    STR_TO_DATE(report_dt, '%Y-%m-%d') AS report_date,
    roa_val
FROM raw_import
-- строку с null убираем так как без выручки ничего нельзя проанализировать.
WHERE rev_str IS NOT NULL;

-- 7. Поиск выбросов (ROA > 50 или выручка > 1 млрд)
SELECT * FROM clean_data WHERE roa_val > 50.00 OR revenue > 1000000000;

-- 8. Описательные статистики
SELECT 
    AVG(revenue) AS avg_revenue,
    STDDEV(revenue) AS std_dev_revenue,
    MAX(revenue) AS max_rev,
    MIN(revenue) AS min_rev
FROM clean_data;
--ОКОННЫЕ ФУНКЦИИ
-- 9. Ранжирование (DENSE_RANK через WINDOW) = считают что-то и добавляют новое значение к строке
SELECT 
    company_name, 
    revenue,
    -- присваивает каждой компании ранг по выручке
    DENSE_RANK() OVER w AS rank_pos
FROM clean_data
WINDOW w AS (ORDER BY revenue DESC)
ORDER BY rank_pos;

-- 10. Разбивка на группы (NTILE через WINDOW)
SELECT 
    company_name, 
    revenue,
    --делит все компании на 3 равные группы
    NTILE(3) OVER w AS tile
FROM clean_data
WINDOW w AS (ORDER BY revenue DESC)
ORDER BY tile, revenue DESC;

-- 11. Смещение (LAG через CTE) = берет значение из предыдущей строки (чтобы сравнить выручку за несколкьо лет)
--with - временная таблица
WITH emp AS (
    SELECT 
        company_name, 
        report_date, 
        revenue,
    --берем выручку и подтягиваем к ней значение из предыдущей строки
        LAG(revenue, 1) OVER w AS prev
    FROM clean_data
    WINDOW w AS (PARTITION BY company_name ORDER BY report_date)
)
SELECT 
    company_name, 
    report_date, 
    revenue, 
    prev,
    --считаем разницу в процентах
    ROUND((revenue - prev) * 100.0 / revenue, 2) AS diff_percent
FROM emp
ORDER BY company_name, report_date;

-- 12. Скользящее среднее (ROWS BETWEEN) = среднее не по всей таблице (только по "окну", п:текущая или соседняя строка)
SELECT 
    company_name, 
    report_date, 
    revenue,
    ROUND(AVG(revenue) OVER w, 2) AS roll_avg
FROM clean_data
WINDOW w AS (
    PARTITION BY company_name
    ORDER BY report_date
    --берем одну строку до текущей и одну после, считаем для них среднее.
    ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING
)
ORDER BY company_name, report_date;

