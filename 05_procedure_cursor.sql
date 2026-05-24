
delimiter //
create procedure display_Email()
begin
	declare vset int default 0;
	declare vname varchar(30);
	declare vid int;
	declare vemail varchar(50);
	
	declare cursor1 cursor for select empno,ename
		from emp;
	
	declare continue handler for not found set vset=1;
	open cursor1;
	read_loop:loop
		fetch cursor1 into vid,vname;
		if vset=1 then
			leave read_loop;
		end if;
		set vemail=genEmail(vid);
	select vid,vname,vemail;
	end loop;
	close cursor1;
end //

delimiter ;	

delimiter //
create procedure cursor_calc_exp()
begin
	declare vset int default 0;
	declare vname varchar(20);
	declare vid int;
	declare vexp int;
	
	declare cursor_1 cursor for select
		ENAME,EMPNO
		from emp;
	declare continue handler for not
		found set vset =1;
	open cursor_1;
	read_loop:LOOP
		fetch cursor_1 into vname,vid;
		if vset =1 then
			leave read_loop;
		end if;
		set vexp = calcExp(vid);
		select vname,vexp;
	end LOOP;
	close cursor_1;
end //
delimiter ;