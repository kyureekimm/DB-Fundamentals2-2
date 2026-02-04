create table publisher (
    reg_no varchar2(5),
    name varchar2(20) not null,
    address varchar2(50), 
    phone varchar2(13) ,
    reg_date date,
    constraint pk_publisher primary key(reg_no)
);

create table book (
    isbn varchar2(13),
    title varchar2(50) not null,
    author varchar2(20) not null,
    publisher varchar2(5),
    price int,
    constraint fk_book foreign key(publisher) references publisher(reg_no)
);
