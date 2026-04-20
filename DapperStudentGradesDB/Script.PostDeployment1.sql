INSERT INTO Students (FirstName, LastName) 
VALUES 
('John', 'Doe'),
('Jane', 'Smith'),
('Alice', 'Johnson'),
('Bob', 'Brown'),
('Charlie', 'Davis'),
('Emily', 'Wilson'),
('Michael', 'Taylor'),
('Sarah', 'Anderson'),
('David', 'Thomas'),
('Laura', 'Moore');

/* по 3-4 оцінки кожному студенту, оцінка від 1 до 12, дати за останній місяць */
INSERT INTO Grades (StudentId, Grade, CreatedAt)
VALUES 
(1, 12, DATEADD(DAY, -2, GETDATE())),
(1, 10, DATEADD(DAY, -8, GETDATE())),
(1, 11, DATEADD(DAY, -15, GETDATE())),
(1, 9, DATEADD(DAY, -22, GETDATE())),

(2, 8, DATEADD(DAY, -1, GETDATE())),
(2, 11, DATEADD(DAY, -7, GETDATE())),
(2, 9, DATEADD(DAY, -14, GETDATE())),

(3, 10, DATEADD(DAY, -3, GETDATE())),
(3, 12, DATEADD(DAY, -10, GETDATE())),
(3, 11, DATEADD(DAY, -18, GETDATE())),
(3, 10, DATEADD(DAY, -25, GETDATE())),

(4, 7, DATEADD(DAY, -4, GETDATE())),
(4, 8, DATEADD(DAY, -11, GETDATE())),
(4, 9, DATEADD(DAY, -20, GETDATE())),

(5, 11, DATEADD(DAY, -5, GETDATE())),
(5, 10, DATEADD(DAY, -12, GETDATE())),
(5, 12, DATEADD(DAY, -19, GETDATE())),
(5, 11, DATEADD(DAY, -26, GETDATE())),

(6, 9, DATEADD(DAY, -2, GETDATE())),
(6, 10, DATEADD(DAY, -9, GETDATE())),
(6, 8, DATEADD(DAY, -16, GETDATE())),

(7, 12, DATEADD(DAY, -6, GETDATE())),
(7, 11, DATEADD(DAY, -13, GETDATE())),
(7, 10, DATEADD(DAY, -21, GETDATE())),
(7, 12, DATEADD(DAY, -28, GETDATE())),

(8, 8, DATEADD(DAY, -3, GETDATE())),
(8, 9, DATEADD(DAY, -10, GETDATE())),
(8, 10, DATEADD(DAY, -17, GETDATE())),

(9, 11, DATEADD(DAY, -4, GETDATE())),
(9, 12, DATEADD(DAY, -11, GETDATE())),
(9, 10, DATEADD(DAY, -23, GETDATE())),
(9, 11, DATEADD(DAY, -29, GETDATE())),

(10, 7, DATEADD(DAY, -5, GETDATE())),
(10, 9, DATEADD(DAY, -12, GETDATE())),
(10, 8, DATEADD(DAY, -24, GETDATE()))


 