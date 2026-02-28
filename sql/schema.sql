CREATE TABLE majors(
  major_id SERIAL PRIMARY KEY,
  major VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE courses(
  course_id SERIAL PRIMARY KEY,
  course VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE students(
  student_id SERIAL PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  major_id INT REFERENCES majors(major_id),
  gpa NUMERIC(3,2)
);

CREATE TABLE majors_courses(
  major_id INT REFERENCES majors(major_id),
  course_id INT REFERENCES courses(course_id),
  PRIMARY KEY(major_id, course_id)
);