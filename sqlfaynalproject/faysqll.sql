create table departments (
    departmentid int primary key,
    departmentname varchar(100)
);

create table students (
    studentid int primary key,
    firstname varchar(50),
    lastname varchar(50),
    email varchar(100),
    birthdate date,
    enrollmentdate date
);

create table courses (
    courseid int primary key,
    coursename varchar(100),
    departmentid int,
    credits int,
    foreign key (departmentid) references departments(departmentid)
);

create table instructors (
    instructorid int primary key,
    firstname varchar(50),
    lastname varchar(50),
    email varchar(100),
    departmentid int,
    salary decimal(10,2),
    foreign key (departmentid) references departments(departmentid)
);

create table enrollments (
    enrollmentid int primary key,
    studentid int,
    courseid int,
    enrollmentdate date,
    foreign key (studentid) references students(studentid),
    foreign key (courseid) references courses(courseid)
);
