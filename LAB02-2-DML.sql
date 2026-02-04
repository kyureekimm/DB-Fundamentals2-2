desc publisher
insert into publisher (reg_no, name, address, phone, reg_date) 
values ('21188', '민음사', '서울시 강남구', '031-515-2000', '1978-03-20');

insert into publisher (reg_no, name, address, phone) 
values ('20881', '문학동네', '경기도 파주시', '031-955-8888');

insert into publisher (reg_no, name, address) 
values ('10581', '창비', '경기도 하남시');

insert into publisher (reg_no, name, address, phone, reg_date)
values ('12348', '김영사', '경기도 파주시', '031-242-1524', '1994-01-01');

insert into publisher (reg_no, name, address, reg_date)
values ('17817', '은유출판', '서울시 은평구', '2014-07-14');

select * from publisher;

desc book
insert into book (isbn, title, author, publisher, price)
values ('323-572493-01', '안나 카레리나', '톨스토이', '21188', 12000);

insert into book (isbn, title, author, publisher, price)
values ('787-123456-02', '전쟁과 평화', '톨스토이', '21188', 9000);

insert into book (isbn, title, author, publisher, price)
values ('983-223344-03', '오만과 편견', '제인 오스틴', '20881', 11000);

insert into book (isbn, title, author, publisher, price)
values ('123-456123-05', '호모 데우스', '유발 하라리', '12348', 19000);

insert into book (isbn, title, author, publisher, price)
values ('987-654321-01', '편집 만세', '리베카 리', '20881', 8000);

select * from book;

update publisher
set name = '파주출판도시', reg_date = '2023-10-04'
where address = '경기도 파주시';

update book
set price = price * 1.2
where author = '톨스토이';

delete from publisher
where phone is null;

select * from publisher;

delete from book
where price < 10000 or publisher = '20881';


