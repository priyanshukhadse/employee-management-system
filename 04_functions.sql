delimiter //
create function genEmail(id int)
returns varchar(30)
deterministic
begin 
	declare vemail varchar(30);
	declare vname varchar(30);
    declare vjob varchar(30);
	select ename,job into vname ,vjob
		from emp where empno=id;
	set vemail = lower(concat(left(vname,3),left(ifnull(vjob,"xxx"),3),'@xyz.com'));
	
	return vemail;
end //
delimiter ;

delimiter //
create function calcExp(id int)
returns int
deterministic
begin
    declare vname varchar(50);
	declare vexp int;
    declare vhdate date;
    select ename,HIREDATE into vname ,vhdate
		from emp where empno=id;
	set vexp=timestampdiff(year,vhdate,curdate());
	return vexp;
end //
delimiter ;

-- delimiter //
-- create function calcExp(hdate date)
-- returns int
-- deterministic
-- begin
-- 	declare vexp int;
-- 	set vexp=timestampdiff(year,hdate,curdate());
-- 	return vexp;
-- end //
-- delimiter ;

