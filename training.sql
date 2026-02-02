--Первый заказ пользователя 
select 
    distinct user_id,
    item
from  Transactions
where transaction_ts in (
    select min(transaction_ts)
    from Transactions
    group by user_id);


--Необходимо вывести рейтинг для комнат, которые хоть раз арендовали
select 
    distinct room_id, 
    floor(avg(rating)) as rating
from Reviews
left join Reservations on Reviews.reservation_id=Reservations.id
where  Reviews.reservation_id in (
        select id from reservations where start_date is not null)
group by room_id;

--Пассажиры с самым длинным ФИО
SELECT name from Passenger
where LENGTH(name) in (
    select max(LENGTH(name)) from Passenger);
        

--Товары, не купленные в 2005 году
select good_name from Goods G
where
good_id not in (
    SELECT distinct good from Payments
    where date between '2005-01-01' and '2005-12-31');


--Категоризовать жилье на economy, comfort, premium по цене
select "economy" as category, count(id) as count
from Rooms
where price<=100
union all
select "comfort" as category, count(id) as count
from Rooms
where price>100 and price<200
union all 
select "premium" as category, count(id) as count
from Rooms
where price>=200;

--Вывести всех членов семьи с фамилией Quincey.
select*from FamilyMembers where member_name like '%Quincey%';

--Найти максимальный возраст (количество лет) среди обучающихся 10 классов на сегодняшний день.
select TIMESTAMPDIFF(year,min(birthday),NOW()) as max_year from Student S
where id in (
    select student from Student_in_class
    where class in (
        select id from Class
        where name like '%10%'
        )
    )


