create table users
(
    id        serial primary key,
    user_name varchar not null,
    password  varchar unique,
    role      varchar
);

create table profiles
(
    id      serial primary key,
    user_id int references users (id),
    email   varchar unique,
    phone   varchar not null
);

create table courses
(
    id    serial primary key,
    title varchar not null,
    price numeric
);

create table lessons
(
    id        serial primary key,
    course_id int references courses (id),
    title     varchar not null,
    duration  int     not null
);

create table enrollments
(
    id            serial primary key,
    user_id       int references users (id),
    course_id     int references courses (id),
    enrolled_date date
);

create table homeworks
(
    id          serial primary key,
    lesson_id   int references lessons (id),
    description text,
    deadline    date
);

create table submissions
(
    id          serial primary key,
    homework_id int references homeworks (id),
    user_id     int references users (id),
    score       int
);

create table certificates
(
    id          serial primary key,
    user_id     int references users (id),
    course_id   int references courses (id),
    issued_date date
);

create table payments
(
    id           serial primary key,
    user_id      int references users (id),
    amount       int,
    payment_date date
);

create table reviews
(
    id        serial primary key,
    user_id   int references users (id),
    course_id int references courses (id),
    rating    int
);

insert into users
values (1, 'aidana', '1234', 'STUDENT'),
       (2, 'admin', 'admin', 'ADMIN');

insert into profiles
values (1, 1, 'aidana@mail.com', '+996700000001'),
       (2, 2, 'admin@mail.com', '+996700000002');

insert into courses
values (1, 'Java Backend', 15000),
       (2, 'Math Base', 8000);

insert into lessons
values (1, 1, 'OOP Basics', 90),
       (2, 2, 'Functions', 60);

insert into enrollments
values (1, 1, 1, '2025-01-10'),
       (2, 1, 2, '2025-01-12');

insert into homeworks
values (1, 1, 'Create class and object', '2025-02-01'),
       (2, 2, 'Solve equations', '2025-02-05');

insert into submissions
values (1, 1, 1, 95),
       (2, 2, 1, 88);

insert into certificates
values (1, 1, 1, '2025-03-01');

insert into payments
values (1, 1, 15000, '2025-01-09');

insert into reviews
values (1, 1, 1, 5),
       (2, 1, 2, 4);