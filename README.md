# 📘 Fitness Club Database --- README (EN/RU)

------------------------------------------------------------------------

# 🇬🇧 README (EN)

## 📝 Author 

**`<Mastykina_LR-23`**\
HW1 --- Relational DB\
2025

------------------------------------------------------------------------

## 📌 Overview

This project contains the logical model (ER diagram) and SQL schema for
managing a **Fitness Club Management System**, created as part of **HW1
--- Relational DB** for **PostgreSQL**.

The database supports: 
- member management\
- trainer hierarchy\
- training programs and sessions\
- rooms and time slots\
- medical restrictions\
- memberships and payments\
- attendance tracking

## 🎯 Why 11 Tables

Although the requirement is 7 tables minimum, **11 tables** model the
domain accurately and allow proper normalization.

### 📄 Tables and Purpose

  Table                           Purpose
  ------------------------------- ------------------------------
  **members**                     Fitness club members
  **trainers**                    Trainers + manager recursion
  **training_programs**           Training program types
  **rooms**                       Rooms/gyms
  **time_slots**                  Morning/evening time slots
  **medical_conditions**          Medical restrictions
  **member_medical_conditions**   M:N member vs. condition
  **sessions**                    Scheduled workouts
  **memberships**                 Membership subscriptions
  **payments**                    Payments for memberships
  **attendance**                  M:N attendance records


Table Descriptions:

1. members — Club Members
Stores personal data about clients: name, contacts, dates, and account status.
Used as a core reference entity in other tables.

2. trainers — Trainers
Contains information about trainers and their hierarchy (trainer → manager).
Implements a recursive relationship via manager_id.

3. training_programs — Training Programs
Describes types of training: personal, group, self-training.
Includes difficulty level and textual description.

4. rooms — Rooms
Represents gym rooms: type, capacity, purpose.

5. time_slots — Time Slots
Represents morning/evening time intervals and pricing multiplier (price_multiplier).
Used for building session schedules.

6. medical_conditions — Medical Conditions
List of medical restrictions that may affect allowed workout intensity.

7. member_medical_conditions — M:N Member ⇄ Condition
Link table between members and medical_conditions.
Includes notes and enforces unique pair (member_id, condition_id).

8. sessions — Workout Sessions
Describes each scheduled workout session:
program
trainer
room
time slot
start and end time
base price
Key entity of the training schedule.

9. memberships — Memberships
A member can have multiple memberships.
Includes start/end dates and status (active / frozen / expired).

10. payments — Payments
Stores payment records for memberships.
Linked with cascading delete (ON DELETE CASCADE).

11. attendance — Session Attendance
Records attendance status:
present, absent, cancelled.
Represents an M:N relationship between members and sessions.
Contains unique pair (session_id, member_id).

------------------------------------------------------------------------

## 📊 ER Diagram

File: **`fitness_club_er.png`**

------------------------------------------------------------------------

## 🗃 SQL Schema

File: **`fitness_club_schema.sql`**

------------------------------------------------------------------------

## 📑 Requirements Compliance

  Requirement          Status
  -------------------- --------
  At least 7 tables    ✔ 
  PK in every table    ✔
  FK everywhere        ✔
  M:N relationships    ✔
  Recursive relation   ✔
  CHECK/UNIQUE         ✔
  3NF                  ✔
  Script runs          ✔
  Script rerunnable    ✔

------------------------------------------------------------------------

# 🇷🇺 README (RU)

## 📝 Автор

**`<Mastykina_LR-23>`**\
HW1 --- Relational DB \
2025

------------------------------------------------------------------------

## 📌 Общая информация

Этот проект содержит логическую модель (ER-диаграмму) и SQL-схему базы
данных для управления **фитнес-клубом**.\
Работа выполнена в рамках задания **HW1 --- Relational DB** и
реализована для **PostgreSQL**.

База данных поддерживает:

-   клиентов\
-   тренеров и их иерархию\
-   тренировочные программы\
-   помещения\
-   временные слоты\
-   медицинские противопоказания\
-   абонементы и оплаты\
-   посещения занятий

## 🎯 Почему выбрано 11 таблиц

Хотя задание требует минимум 7 таблиц, реальная предметная область
включает больше сущностей.\
Использование **11 таблиц** обеспечивает:

-   корректную нормализацию данных\
-   отсутствие дублирования\
-   гибкость расширения системы\
-   точное моделирование бизнес-процессов фитнес-клуба

### 📄 Таблицы и их назначение

  --------------------------------------------------------------------------
  Таблица                         Назначение
  ------------------------------- ------------------------------------------
  **members**                     Клиенты клуба

  **trainers**                    Тренеры + рекурсивная иерархия менеджеров

  **training_programs**           Программы тренировок

  **rooms**                       Помещения/залы

  **time_slots**                  Утренние/вечерние интервалы времени

  **medical_conditions**          Медицинские противопоказания

  **member_medical_conditions**   M:N связь «клиент --- противопоказание»

  **sessions**                    Конкретные занятия по расписанию

  **memberships**                 Абонементы клиентов

  **payments**                    Оплаты абонементов

  **attendance**                  M:N связь «клиент --- занятие» (посещения)
  --------------------------------------------------------------------------

Описание таблиц:

1. members — Клиенты клуба
Хранятся сведения о клиентах: ФИО, контактные данные, даты, статус аккаунта.
Используются другими таблицами как ключевая сущность.

2. trainers — Тренеры
Содержит информацию о тренерах и их иерархии (тренер → менеджер).
Использует рекурсивную связь manager_id → trainer_id.

3. training_programs — Программы тренировок
Описание типов тренировок: персональные, групповые, самостоятельные.
Включает уровень сложности и текстовое описание.

4. rooms — Помещения
Отражает спортивные залы/комнаты: тип, вместимость, назначение.

5. time_slots — Временные слоты
Устанавливает интервалы (утро, вечер) и ценовой коэффициент через price_multiplier.
Используется для построения расписания.

6. medical_conditions — Медицинские состояния
Содержит список медицинских противопоказаний, которые влияют на разрешённую нагрузку.

7. member_medical_conditions — Связь M:N клиент ⇄ противопоказания
Связующая таблица между members и medical_conditions.
Хранит заметки и уникальную пару (member_id, condition_id).

8. sessions — Тренировочные сессии
Описывает каждое занятие в расписании:
программа
тренер
зал
временной слот
время начала и конца
базовая цена
Ключевая сущность расписания.

9. memberships — Абонементы
У клиента может быть несколько абонементов.
В таблице проверяются даты и статус (active / frozen / expired).

10. payments — Оплаты
Хранит информацию об оплатах абонементов.
Связана с абонементами каскадным удалением (ON DELETE CASCADE).

11. attendance — Посещения занятий
Фиксирует статус посещения:
present, absent, cancelled.
Является связью M:N между members и sessions:
один клиент посещает много сессий, одна сессия — много клиентов.
Содержит уникальную пару (session_id, member_id).

------------------------------------------------------------------------

## 📊 ER-диаграмма

Файл: **`fitness_club_er.png`**

------------------------------------------------------------------------

## 🗃 SQL-схема

Файл: **`fitness_club_schema.sql`**

Скрипт: - удаляет старые таблицы\
- создаёт таблицы в правильном порядке\
- включает PK, FK, CHECK, UNIQUE, DEFAULT\
- использует каскадные правила

------------------------------------------------------------------------

## 📑 Соответствие требованиям задания

  Требование                       Выполнено
  -------------------------------- -------------
  ≥ 7 таблиц                       ✔ 
  PK в каждой таблице              ✔
  Все связи через FK               ✔
  M:N связи через таблицы-связки   ✔
  Рекурсивная связь                ✔
  CHECK/UNIQUE                     ✔
  Корректные типы данных           ✔
  3NF                              ✔
  Скрипт исполняется               ✔
  Скрипт повторно запускаемый      ✔

------------------------------------------------------------------------


