use cms;

insert into `user` (idpolsovatel, name, surname, password, role, log_in, status)
values (1,'Анатолий', 'Смирнов', '1234Home', 'админ', '89199199009', 'non active'),
(2, 'Алина', 'Леонова', 'Base12999', 'админ', '89099092112', 'blocked'),
(3, 'Марина', 'Репина', 'WhiteSnow12', 'владелец', '89199199009', 'active'),
(4, 'Игнат', 'Ренатов', 'Buldog56', 'рядовой', '89638524565', 'active'),
(5, 'Тимофей', 'Микрюков', 'Vector2025', 'админ', '89129789009', 'active');

select * from `user`;

insert into `access_group` (idaccess_level, access_level)
values (1, 'base'),
(2, 'advansed'),
(3, 'master');

select * from `access_group`;

insert into `privilege` (idpriv,privilege)
values (1, 'доступ в интернет'),
(2, 'доступ к серверам'),
(3, 'доступ к базе данных'),
(4, 'разрешение на создание баз данных'),
(5, 'разрешение на создание серверов'),
(6, 'бесплатный кофе'),
(7, 'доступ к учетным записям'),
(8, 'разрешение на создание учетных записей'),
(9, 'доступ к своей учетной записи'),
(10, 'доступ к рабочей сети ethernet');

select * from `privilege`;

insert into `access_group_has_privilege` (access_group_idaccess_level, privilege_idpriv)
values (1, 1),
(1, 6),
(1, 9),
(1, 10),
(2, 2),
(2, 3),
(3, 4),
(3, 5),
(3, 7), 
(3, 8);

select * from `access_group_has_privilege`;

select * from `user` -- выбор всех активных пользователей, сортировка их по фамилии
where `status` = 'active' 
order by `surname`;

select * from `user` -- выбор пользователей, которые ни разу не логинились
where `last_login` is null;

update `user` -- обновление логина определенноого пользователя
set `log_in` = 'mar_rep@gmail.com' 
where `idpolsovatel` = '3';

select GROUP_CONCAT(`idpolsovatel`) into @user_ids from `user` -- обновляем статус пользователя на неактивен, если дата последнего входа была более года назад
where `last_login` < DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
  and `status` = 'active';

update `user` 
set `status` = 'non active' 
where FIND_IN_SET(`idpolsovatel`, @user_ids) > 0;

select name, surname, role from `user`; -- вывод имени, фамилии и роли пользователей

select * from `access_group_has_privilege` -- вывод списка всех прав для конкретной роли (запрос сделан не до конца - выводит привилегии всех ролей)
inner join `access_group` on access_group_idaccess_level = idaccess_level
inner join `privilege` on privilege_idpriv = idpriv;
