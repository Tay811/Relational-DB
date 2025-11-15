-- =========================================================
-- HW1 – Fitness Club Management
-- =========================================================


-- =========================================================
-- 0. Drop existing tables (for rerun safety)
-- =========================================================

DROP TABLE IF EXISTS attendance,
                     payments,
                     member_medical_conditions,
                     memberships,
                     sessions,
                     time_slots,
                     medical_conditions,
                     trainers,
                     training_programs,
                     rooms,
                     members
CASCADE;


-- =========================================================
-- 1. Core reference tables
-- =========================================================

-- 1.1 Members (club clients)
CREATE TABLE members (
    member_id SERIAL PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100) UNIQUE,
    birth_date DATE,
    registration_date DATE NOT NULL DEFAULT CURRENT_DATE,
    status VARCHAR(20) NOT NULL CHECK (status IN ('active', 'frozen', 'cancelled'))
);

-- 1.2 Trainers (with recursive manager hierarchy)
CREATE TABLE trainers (
    trainer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    phone VARCHAR(20),
    qualification VARCHAR(150),
    manager_id INT,
    CONSTRAINT fk_trainer_manager
        FOREIGN KEY (manager_id)
        REFERENCES trainers(trainer_id)
        ON DELETE SET NULL
);

-- 1.3 Training programs
CREATE TABLE training_programs (
    program_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    type VARCHAR(20) NOT NULL CHECK (type IN ('group', 'personal', 'self')),
    difficulty_level VARCHAR(50),
    description TEXT
);

-- 1.4 Rooms
CREATE TABLE rooms (
    room_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    type VARCHAR(50) NOT NULL,
    capacity INT NOT NULL CHECK (capacity > 0),
    description TEXT
);

-- 1.5 Time slots (morning / evening, etc.)
CREATE TABLE time_slots (
    time_slot_id SERIAL PRIMARY KEY,
    name VARCHAR(20) NOT NULL CHECK (name IN ('morning', 'evening')),
    start_hour INT NOT NULL CHECK (start_hour BETWEEN 0 AND 23),
    end_hour INT NOT NULL CHECK (end_hour BETWEEN 0 AND 23),
    price_multiplier NUMERIC(4,2) NOT NULL CHECK (price_multiplier > 0)
);

-- 1.6 Medical conditions
CREATE TABLE medical_conditions (
    condition_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    severity VARCHAR(20) CHECK (severity IN ('mild', 'moderate', 'severe')),
    description TEXT
);


-- =========================================================
-- 2. Operational tables
-- =========================================================

-- 2.1 Training sessions
CREATE TABLE sessions (
    session_id SERIAL PRIMARY KEY,
    program_id INT NOT NULL,
    trainer_id INT, -- may be NULL for self-training
    room_id INT NOT NULL,
    time_slot_id INT NOT NULL,
    start_time TIMESTAMP NOT NULL,
    end_time TIMESTAMP NOT NULL,
    capacity INT NOT NULL CHECK (capacity > 0),
    base_price NUMERIC(8,2) NOT NULL CHECK (base_price >= 0),

    CONSTRAINT fk_session_program
        FOREIGN KEY (program_id)
        REFERENCES training_programs(program_id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_session_trainer
        FOREIGN KEY (trainer_id)
        REFERENCES trainers(trainer_id)
        ON DELETE SET NULL,

    CONSTRAINT fk_session_room
        FOREIGN KEY (room_id)
        REFERENCES rooms(room_id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_session_time_slot
        FOREIGN KEY (time_slot_id)
        REFERENCES time_slots(time_slot_id)
        ON DELETE RESTRICT,

    CONSTRAINT chk_session_time
        CHECK (end_time > start_time)
);

-- 2.2 Memberships (subscriptions)
CREATE TABLE memberships (
    membership_id SERIAL PRIMARY KEY,
    member_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL CHECK (status IN ('active', 'frozen', 'expired')),
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),

    CONSTRAINT fk_membership_member
        FOREIGN KEY (member_id)
        REFERENCES members(member_id)
        ON DELETE CASCADE,

    CONSTRAINT chk_membership_dates
        CHECK (end_date >= start_date)
);

-- 2.3 Payments for memberships
CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    membership_id INT NOT NULL,
    payment_date DATE NOT NULL DEFAULT CURRENT_DATE,
    amount NUMERIC(10,2) NOT NULL CHECK (amount > 0),
    method VARCHAR(20) NOT NULL CHECK (method IN ('cash', 'card', 'online')),

    CONSTRAINT fk_payment_membership
        FOREIGN KEY (membership_id)
        REFERENCES memberships(membership_id)
        ON DELETE CASCADE
);

-- 2.4 Attendance (M:N between members and sessions)
CREATE TABLE attendance (
    attendance_id SERIAL PRIMARY KEY,
    session_id INT NOT NULL,
    member_id INT NOT NULL,
    status VARCHAR(20) NOT NULL CHECK (status IN ('present', 'absent', 'cancelled')),
    checkin_time TIMESTAMP,

    CONSTRAINT fk_attendance_session
        FOREIGN KEY (session_id)
        REFERENCES sessions(session_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_attendance_member
        FOREIGN KEY (member_id)
        REFERENCES members(member_id)
        ON DELETE CASCADE,

    -- same person cannot attend the same session twice
    CONSTRAINT uq_attendance UNIQUE (session_id, member_id)
);

-- 2.5 Member–medical condition (M:N between members and medical_conditions)
CREATE TABLE member_medical_conditions (
    id SERIAL PRIMARY KEY,
    member_id INT NOT NULL,
    condition_id INT NOT NULL,
    notes TEXT,

    CONSTRAINT fk_mmc_member
        FOREIGN KEY (member_id)
        REFERENCES members(member_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_mmc_condition
        FOREIGN KEY (condition_id)
        REFERENCES medical_conditions(condition_id)
        ON DELETE CASCADE,

    -- prevent duplicate condition for the same member
    CONSTRAINT uq_mmc_member_condition UNIQUE (member_id, condition_id)
);
