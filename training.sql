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

--Вывести вылеты в определенное время
select*from trip 
where time_out>='1900-01-01 10:00' and time_out<='1900-01-01 14:00' 

--Траты членов семьи в 2005 году
select 
member_name,
status,
sum(amount*unit_price) as costs
from FamilyMembers f 
JOIN Payments p ON member_id=family_member
where amount is not null 
and date>='2005-01-01' 
and date<='2005-12-31'
group by member_id

--Найти процент учеников, родившихся в 2000м году
select FLOOR(COUNT(id)*100/(select COUNT(*) from Student)) as percent
from Student
where id in (select id from Student where birthday like '%2000%')

--Возраст самого молодого обучающегося
select TIMESTAMPDIFF(year, MAX(birthday), NOW()) as year from Student

--Перенести занятия на 30 минут вперед
update Timepair set 
start_pair=TIMESTAMPADD(MINUTE,30,start_pair), 
end_pair=TIMESTAMPADD(MINUTE,30,end_pair)

