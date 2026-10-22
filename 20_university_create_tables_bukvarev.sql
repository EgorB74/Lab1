-- 1. Сначала создаем родительскую таблицу (кафедры)
CREATE TABLE departments (
    department_num integer NOT NULL,
    faculty_code integer NOT NULL,
    department_name text NOT NULL,
    degree_granting_department boolean NOT NULL,
    website text,
    phone text,
    CONSTRAINT departments_pkey PRIMARY KEY (department_num)
);

-- 2. Затем создаем дочернюю таблицу (лаборатории) со связью
CREATE TABLE labs (
    lab_num integer NOT NULL,
    lab_name text NOT NULL,
    line_of_activity text NOT NULL,
    head_of_lab text,
    jobs_ammount integer NOT NULL,
    equipment_availability boolean NOT NULL,
    department_num integer,
    CONSTRAINT labs_pkey PRIMARY KEY (lab_num),
    
    -- Внешний ключ с каскадным удалением и обновлением
    CONSTRAINT fk_labs_department FOREIGN KEY (department_num) 
        REFERENCES departments (department_num)
        ON DELETE CASCADE  -- При удалении кафедры удалятся все её лаборатории
        ON UPDATE CASCADE  -- При изменении ID кафедры он изменится в лабораториях
);
