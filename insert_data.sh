#!/bin/bash

CONTAINER_NAME="my-postgres"
DB_NAME="students"
DB_USER="postgres"

PSQL="docker exec -i $CONTAINER_NAME psql -U $DB_USER -d $DB_NAME -t --no-align -c"

echo "Truncating tables..."
$PSQL "TRUNCATE students, majors, courses, majors_courses RESTART IDENTITY CASCADE"

echo "Inserting majors and courses..."
cat data/courses.csv | while IFS="," read MAJOR COURSE
do
  if [[ $MAJOR != "major" ]]
  then
    MAJOR_ID=$($PSQL "SELECT major_id FROM majors WHERE major='$MAJOR'")
    if [[ -z $MAJOR_ID ]]
    then
      $PSQL "INSERT INTO majors(major) VALUES('$MAJOR')"
      MAJOR_ID=$($PSQL "SELECT major_id FROM majors WHERE major='$MAJOR'")
    fi

    COURSE_ID=$($PSQL "SELECT course_id FROM courses WHERE course='$COURSE'")
    if [[ -z $COURSE_ID ]]
    then
      $PSQL "INSERT INTO courses(course) VALUES('$COURSE')"
      COURSE_ID=$($PSQL "SELECT course_id FROM courses WHERE course='$COURSE'")
    fi

    $PSQL "INSERT INTO majors_courses(major_id, course_id) VALUES($MAJOR_ID, $COURSE_ID)"
  fi
done

echo "Inserting students..."
cat data/students.csv | while IFS="," read FIRST LAST MAJOR GPA
do
  if [[ $FIRST != "first_name" ]]
  then
    MAJOR_ID=$($PSQL "SELECT major_id FROM majors WHERE major='$MAJOR'")
    if [[ -z $MAJOR_ID ]]; then MAJOR_ID="NULL"; fi

    $PSQL "INSERT INTO students(first_name,last_name,major_id,gpa) VALUES('$FIRST','$LAST',$MAJOR_ID,$GPA)"
  fi
done
