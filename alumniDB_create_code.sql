create database AlumniDB
use AlumniDB


create table register(

reg_id int primary key identity (0,1),
stdnt_fname varchar(80),
stdnt_lname varchar(80),
stdnt_acdmc_email varchar(80),
pass varchar(100),
grad_major varchar(100),
grad_year char(4),
bach_degre varchar(100),
stdnt_id char(6),

grad_project_nm varchar(100), 
)



create table student(

stdnt_id char(6) primary key,
stdnt_ntnl_id char(14) ,
stdnt_email varchar(80) ,
stdnt_phone char(15),
stdnt_adrs varchar(100),
birth_day varchar(50),
reg_id int

constraint std_con foreign key (reg_id) references register(reg_id),
)


create table job_exp(

job_id int primary key identity (0,1),
job_type bit , -- 0 is training 1 is a job 
j_strt_date varchar(80) ,
j_end_date varchar(80) , 
org_name varchar(80),
org_addrs varchar(80),
org_phone char(15),
other_info varchar(2000)


)


--many to many link student to job experince 
create table has_link (

stdnt_id char(6) ,
job_id int ,

primary key (stdnt_id , job_id),
constraint has_link_con1 foreign key (stdnt_id) references student(stdnt_id),
constraint has_link_con2 foreign key (job_id) references job_exp(job_id)

)





