-- =====================================================================
-- Практическая работа 2. Логическое проектирование БД
-- БД «Аптека» (вариант 17). Скрипт создания таблиц.
-- СУБД: MySQL 5.5+ (dbForge Studio for MySQL)
-- Примечание: CHECK-ограничения проверяются только в MySQL 8.0.16+,
-- в более старых версиях они принимаются, но не действуют.
-- =====================================================================
SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS apteka
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE apteka;

-- Повторный запуск: сначала удаляем дочерние таблицы
DROP TABLE IF EXISTS Prodazhi;
DROP TABLE IF EXISTS Recepty;
DROP TABLE IF EXISTS Prodavcy;
DROP TABLE IF EXISTS Pokupateli;
DROP TABLE IF EXISTS Lekarstva;

-- ---------------------------------------------------------------------
-- Лекарства
-- ---------------------------------------------------------------------
CREATE TABLE Lekarstva (
  Kod_lekarstva  INT           NOT NULL AUTO_INCREMENT,
  Nazvanie       VARCHAR(100)  NOT NULL,
  Tip            VARCHAR(20)   NOT NULL,
  Vid            VARCHAR(30)   NOT NULL,
  Cena           DECIMAL(10,2) NOT NULL,
  Ostatok        INT           NOT NULL DEFAULT 0,
  Srok_godnosti  DATE          NULL,
  PRIMARY KEY (Kod_lekarstva),
  CONSTRAINT CK_Lekarstva_Tip     CHECK (Tip IN ('Готовое', 'Изготовляемое')),
  CONSTRAINT CK_Lekarstva_Cena    CHECK (Cena > 0),
  CONSTRAINT CK_Lekarstva_Ostatok CHECK (Ostatok >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
-- Покупатели
-- ---------------------------------------------------------------------
CREATE TABLE Pokupateli (
  Kod_pokupatelya INT          NOT NULL AUTO_INCREMENT,
  Familiya        VARCHAR(40)  NOT NULL,
  Imya            VARCHAR(30)  NOT NULL,
  Otchestvo       VARCHAR(40)  NULL,
  Adres           VARCHAR(100) NULL,
  Gorod           VARCHAR(50)  NULL,
  Telefon         VARCHAR(15)  NOT NULL,
  PRIMARY KEY (Kod_pokupatelya),
  CONSTRAINT UQ_Pokupateli_Telefon UNIQUE (Telefon)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
-- Продавцы
-- ---------------------------------------------------------------------
CREATE TABLE Prodavcy (
  Kod_prodavca      INT         NOT NULL AUTO_INCREMENT,
  Familiya          VARCHAR(40) NOT NULL,
  Imya              VARCHAR(30) NOT NULL,
  Otchestvo         VARCHAR(40) NULL,
  Data_postupleniya DATE        NOT NULL,
  Data_rozhdeniya   DATE        NOT NULL,
  Obrazovanie       VARCHAR(50) NULL,
  PRIMARY KEY (Kod_prodavca),
  CONSTRAINT CK_Prodavcy_Dates CHECK (Data_postupleniya > Data_rozhdeniya)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
-- Рецепты  (связь «Получает»: Покупатели 1 : M Рецепты)
-- ---------------------------------------------------------------------
CREATE TABLE Recepty (
  Nomer_recepta   INT          NOT NULL,
  Data_vydachi    DATE         NOT NULL,
  FIO_vracha      VARCHAR(100) NOT NULL,
  Diagnoz         TEXT         NOT NULL,
  Kod_pokupatelya INT          NOT NULL,
  PRIMARY KEY (Nomer_recepta),
  CONSTRAINT FK_Recepty_Pokupateli FOREIGN KEY (Kod_pokupatelya)
    REFERENCES Pokupateli (Kod_pokupatelya)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
-- Продажи  (связи «Оформляет», «Продаётся в», «Отпускается по», «Совершает»)
-- ---------------------------------------------------------------------
CREATE TABLE Prodazhi (
  Kod_prodazhi    INT      NOT NULL AUTO_INCREMENT,
  Data_prodazhi   DATETIME NOT NULL,   -- дата и время задаются при вставке (NOW())
  Kolichestvo     INT      NOT NULL,
  Kod_lekarstva   INT      NOT NULL,
  Kod_prodavca    INT      NOT NULL,
  Nomer_recepta   INT      NULL,   -- NULL: продажа без рецепта
  Kod_pokupatelya INT      NULL,   -- NULL: покупатель не зарегистрирован
  PRIMARY KEY (Kod_prodazhi),
  CONSTRAINT CK_Prodazhi_Kolichestvo CHECK (Kolichestvo > 0),
  CONSTRAINT FK_Prodazhi_Lekarstva  FOREIGN KEY (Kod_lekarstva)
    REFERENCES Lekarstva (Kod_lekarstva)    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT FK_Prodazhi_Prodavcy   FOREIGN KEY (Kod_prodavca)
    REFERENCES Prodavcy (Kod_prodavca)      ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT FK_Prodazhi_Recepty    FOREIGN KEY (Nomer_recepta)
    REFERENCES Recepty (Nomer_recepta)      ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT FK_Prodazhi_Pokupateli FOREIGN KEY (Kod_pokupatelya)
    REFERENCES Pokupateli (Kod_pokupatelya) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
