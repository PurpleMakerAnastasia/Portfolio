/*ЗАДАЧА от VK
Первый заказ пользователя 

Выведи для каждого пользователя первое наименование, которое он заказал (первое по времени транзакции).
Поля в результирующей таблице:
user_id
item
*/

-- РЕШЕНИЕ
select 
    distinct user_id,
    item
from  Transactions
where transaction_ts in (
    select min(transaction_ts)
    from Transactions
    group by user_id);


/*ЗАДАЧА
Рейтинг арендованных комнат

Необходимо вывести рейтинг для комнат, которые хоть раз арендовали, как среднее значение рейтинга отзывов округленное до целого вниз.
Используйте конструкцию "as rating" для вывода рейтинга.
Поля в результирующей таблице:
room_id
rating
*/

--РЕШЕНИЕ
select 
    distinct room_id, 
    floor(avg(rating)) as rating
from Reviews
left join Reservations on Reviews.reservation_id=Reservations.id
where  Reviews.reservation_id in (
        select id from reservations where start_date is not null)
group by room_id;

