/*
مشروع: نظام إدارة مكتبة جامعية

يهدف هذا المشروع إلى تصميم قاعدة بيانات لإدارة الطلاب والكتب
وعمليات الاستعارة والإرجاع داخل مكتبة جامعية باستخدام sql.

تم إعداد هذا المشروع لأغراض تعليمية وتطبيقية.
*/

/*
إنشاء جدول الطلاب.

يحتوي هذا الجدول على البيانات الأساسية الخاصة بالطلاب.
*/

create table students (
    student_id int primary key,
    first_name varchar(50),
    last_name varchar(50),
    major varchar(50),
    academic_year int,
    birth_date date
);

/*
إنشاء جدول الكتب.

يحتوي هذا الجدول على معلومات الكتب المتوفرة في المكتبة.
*/

create table books (
    book_id int primary key,
    title varchar(100),
    author_name varchar(100),
    category varchar(50),
    publication_year int
);

/*
إنشاء جدول الاستعارات.

يستخدم هذا الجدول لتسجيل عمليات استعارة الكتب وإرجاعها.
*/

create table loans (
    loan_id int primary key,
    student_id int,
    book_id int,
    borrow_date date,
    due_date date,
    return_date date,
    status varchar(20),

    foreign key (student_id) references students(student_id),
    foreign key (book_id) references books(book_id)
);

/*
إدراج بيانات الطلاب.
*/

insert into students values
(1,'ahmed','benali','biology',1,'2005-03-12'),
(2,'yacine','khaldi','biology',1,'2004-08-25'),
(3,'sara','mansouri','chemistry',2,'2003-11-15'),
(4,'amine','hamdi','mathematics',2,'2004-05-10'),
(5,'nour','bensaid','biology',1,'2005-07-22');

/*
إدراج بيانات الكتب.
*/

insert into books values
(1,'database systems','thomas connolly','technology',2018),
(2,'sql fundamentals','john patrick','technology',2020),
(3,'general biology','campbell','science',2021),
(4,'organic chemistry','smith','science',2019),
(5,'linear algebra','john lay','education',2017);

/*
إدراج بيانات عمليات الاستعارة.
*/

insert into loans values
(1,1,2,'2026-06-01','2026-06-15',null,'borrowed'),
(2,2,1,'2026-05-20','2026-06-05','2026-06-04','returned'),
(3,3,3,'2026-06-10','2026-06-24',null,'borrowed'),
(4,4,5,'2026-06-05','2026-06-20','2026-06-18','returned'),
(5,5,4,'2026-06-12','2026-06-26',null,'borrowed');

/*
عرض جميع سجلات الطلاب.
*/

select * from students;

/*
عرض جميع سجلات الكتب.
*/

select * from books;

/*
عرض جميع عمليات الاستعارة.
*/

select * from loans;

/*
عرض الكتب التابعة لتصنيف technology.
*/

select *
from books
where category = 'technology';

/*
عرض الطلاب المسجلين في تخصص biology.
*/

select *
from students
where major = 'biology';

/*
عرض الكتب المنشورة بعد سنة 2019.
*/

select *
from books
where publication_year > 2019;

/*
استخراج بيانات الطلاب والكتب المرتبطة بعمليات الاستعارة.
*/

select
    s.first_name,
    s.last_name,
    b.title
from loans l
join students s
on l.student_id = s.student_id
join books b
on l.book_id = b.book_id;

/*
عرض تفاصيل عمليات الاستعارة مع بيانات الطالب والكتاب.
*/

select
    l.loan_id,
    s.first_name,
    s.last_name,
    b.title,
    l.borrow_date,
    l.status
from loans l
join students s
on l.student_id = s.student_id
join books b
on l.book_id = b.book_id;

/*
حساب عدد الكتب في كل تصنيف.
*/

select
    category,
    count(*) as total_books
from books
group by category;

/*
حساب عدد الكتب المستعارة لكل طالب.
*/

select
    s.student_id,
    s.first_name,
    s.last_name,
    count(l.loan_id) as borrowed_books
from students s
left join loans l
on s.student_id = l.student_id
group by
    s.student_id,
    s.first_name,
    s.last_name;

/*
استخراج الطلاب الأكثر استعارة للكتب.
*/

select
    s.student_id,
    s.first_name,
    s.last_name,
    count(l.loan_id) as borrowed_books
from students s
join loans l
on s.student_id = l.student_id
group by
    s.student_id,
    s.first_name,
    s.last_name
order by borrowed_books desc;

/*
عرض الكتب غير المستعارة حالياً.
*/

select *
from books
where book_id not in (
    select book_id
    from loans
    where status = 'borrowed'
);

/*
عرض الطلاب الذين لديهم كتب لم تتم إعادتها.
*/

select
    s.first_name,
    s.last_name,
    b.title
from loans l
join students s
on l.student_id = s.student_id
join books b
on l.book_id = b.book_id
where l.status = 'borrowed';

/*
عرض عمليات الاستعارة المتأخرة عن تاريخ الإرجاع المحدد.
*/

select *
from loans
where status = 'borrowed'
and due_date < current_date;

/*
تحديث حالة عملية استعارة بعد إعادة الكتاب.
*/

update loans
set
    status = 'returned',
    return_date = '2026-06-20'
where loan_id = 1;

/*
إضافة طالب جديد إلى قاعدة البيانات.
*/

insert into students values
(6,'karim','saadi','physics',1,'2005-09-14');

/*
إضافة كتاب جديد إلى قاعدة البيانات.
*/

insert into books values
(6,'computer networks','andrew tanenbaum','technology',2022);

/*
حذف عملية استعارة من قاعدة البيانات.
*/

delete from loans
where loan_id = 5;

/*
شكرا للإطلاع على عملي ⁦:⁠^⁠)⁩
*/
