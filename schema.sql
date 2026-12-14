CREATE TABLE students (
    id          BIGSERIAL PRIMARY KEY,
    first_name  VARCHAR(100) NOT NULL,
    last_name   VARCHAR(100) NOT NULL,
    email       VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE courses (
    id          BIGSERIAL PRIMARY KEY,
    title       VARCHAR(200) NOT NULL,
    description TEXT,
    credits     INTEGER NOT NULL CHECK (credits > 0)
);

CREATE TABLE enrollments (
    id              BIGSERIAL PRIMARY KEY,
    student_id      BIGINT NOT NULL REFERENCES students(id) ON DELETE CASCADE,
    course_id       BIGINT NOT NULL REFERENCES courses(id)  ON DELETE CASCADE,
    enrollment_date DATE   NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT uq_enrollment UNIQUE (student_id, course_id)
);

CREATE INDEX idx_enrollments_course  ON enrollments(course_id);