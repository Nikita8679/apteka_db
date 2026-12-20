-- =====================================================================
-- БД «Аптека» (вариант 17). Скрипт наполнения тестовыми данными.
-- Данные вымышленные. Запускать после 01_create_tables.sql
-- =====================================================================
SET NAMES utf8mb4;
USE apteka;

-- Lekarstva
INSERT INTO Lekarstva (Kod_lekarstva, Nazvanie, Tip, Vid, Cena, Ostatok, Srok_godnosti) VALUES
  (1, 'Парацетамол 500 мг', 'Готовое', 'таблетки', 45.50, 120, '2027-08-31'),
  (2, 'Амоксициллин 500 мг', 'Готовое', 'таблетки', 215.00, 40, '2027-05-31'),
  (3, 'Левомеколь', 'Готовое', 'мази', 128.00, 35, '2027-03-15'),
  (4, 'Настойка пустырника', 'Изготовляемое', 'настойки', 74.00, 18, '2027-02-28');

-- Pokupateli
INSERT INTO Pokupateli (Kod_pokupatelya, Familiya, Imya, Otchestvo, Adres, Gorod, Telefon) VALUES
  (1, 'Иванов', 'Пётр', 'Сергеевич', 'ул. Ленина, д. 12, кв. 5', 'Москва', '+79001112233'),
  (2, 'Смирнова', 'Анна', 'Викторовна', 'пр. Мира, д. 45, кв. 17', 'Казань', '+79002223344'),
  (3, 'Козлова', 'Мария', NULL, 'ул. Гагарина, д. 8, кв. 31', 'Тула', '+79003334455');

-- Prodavcy
INSERT INTO Prodavcy (Kod_prodavca, Familiya, Imya, Otchestvo, Data_postupleniya, Data_rozhdeniya, Obrazovanie) VALUES
  (1, 'Сидорова', 'Елена', 'Николаевна', '2021-03-15', '1990-07-22', 'Среднее специальное'),
  (2, 'Кузнецов', 'Дмитрий', 'Андреевич', '2023-09-01', '1995-11-03', 'Высшее фармацевтическое'),
  (3, 'Воробьёва', 'Ирина', 'Павловна', '2025-02-10', '2000-05-18', 'Среднее специальное');

-- Recepty
INSERT INTO Recepty (Nomer_recepta, Data_vydachi, FIO_vracha, Diagnoz, Kod_pokupatelya) VALUES
  (100234, '2026-12-10', 'Орлов Сергей Иванович', 'Острый бронхит', 1),
  (100235, '2026-12-14', 'Волкова Татьяна Петровна', 'Ангина', 2),
  (100251, '2026-12-18', 'Орлов Сергей Иванович', 'Острый бронхит (повторный курс)', 1);

-- Prodazhi
INSERT INTO Prodazhi (Kod_prodazhi, Data_prodazhi, Kolichestvo, Kod_lekarstva, Kod_prodavca, Nomer_recepta, Kod_pokupatelya) VALUES
  (1, '2026-12-15 10:15:00', 1, 2, 1, 100234, 1),
  (2, '2026-12-16 12:40:00', 2, 1, 2, NULL, 2),
  (3, '2026-12-18 17:05:00', 1, 3, 1, NULL, NULL),
  (4, '2026-12-19 11:20:00', 1, 2, 3, 100235, 2);

-- Проверка результата
SELECT * FROM Lekarstva;
SELECT * FROM Pokupateli;
SELECT * FROM Prodavcy;
SELECT * FROM Recepty;
SELECT * FROM Prodazhi;
