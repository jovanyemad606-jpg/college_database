CREATE DATABASE College_DB;
use College_DB ; 

create table Students (
ID_st int,
FS_name varchar(50),
LS_name varchar(50),
age int ,
Grade varchar(50),
Email varchar(50),
Address varchar(50),
money float ,
dep_st varchar(100),
constraint pk_ID_st primary key (ID_st),
constraint fk_ID_st foreign key (dep_st)
references Department(nam_dep) on delete cascade on update cascade
);

alter table Students 
add column phone varchar(11) ;


create table Employees(
ID_em int ,
fs_name varchar(50),
ls_name varchar(50),
Experence float ,
age int ,
level_em varchar(50),
Email varchar(50),
Address varchar(50),
salary float ,
mge int ,
dep_em varchar(100),
constraint pk_ID_em primary key (ID_em),
constraint fk_ID_em foreign key (mge)
references Employees(ID_em) on delete set null on update cascade  ,
constraint fk_dep_em foreign key (dep_em)
references Department(nam_dep) on delete set null on update cascade 
);

create table Rooms (
num_room int,
building varchar(10),
constraint pk_room primary key(num_room,building)
);


create table courses(
num_st int ,
ID_cou int,
cou_name varchar(10),
hours float ,
constraint pk_ID_cou primary key(num_st)
);

alter table courses
drop column ID_cou ;


CREATE TABLE Student_Courses (
    student_id INT,
    course_id INT,
    primary key (student_id, course_id),
FOREIGN KEY (student_id)
REFERENCES Students(ID_st) ON DELETE CASCADE,
FOREIGN KEY (course_id)
REFERENCES courses(num_st) ON DELETE CASCADE
);

create table Department (
ID int ,
nam_dep varchar(100),
st_date date ,
constraint pk_ID primary key(nam_dep)
);

insert into rooms(num_room,building)
values(101, 'A'), (102, 'A'), (103, 'A'), (104, 'A'), (105, 'A'),
(201, 'A'), (202, 'A'), (203, 'A'), (204, 'A'), (205, 'A'),
(301, 'A'), (302, 'A'), (303, 'A'), (304, 'A'), (305, 'A'),

(101, 'B'), (102, 'B'), (103, 'B'), (104, 'B'), (105, 'B'),
(201, 'B'), (202, 'B'), (203, 'B'), (204, 'B'), (205, 'B'),
(301, 'B'), (302, 'B'), (303, 'B'), (304, 'B'), (305, 'B'),

(101, 'C'), (102, 'C'), (103, 'C'), (104, 'C'), (105, 'C'),
(201, 'C'), (202, 'C'), (203, 'C'), (204, 'C'), (205, 'C'),
(301, 'C'), (302, 'C'), (303, 'C'), (304, 'C'), (305, 'C'),

(101, 'D'), (102, 'D'), (103, 'D'), (104, 'D'), (105, 'D'),
(201, 'D'), (202, 'D'), (203, 'D'), (204, 'D'), (205, 'D'),
(301, 'D'), (302, 'D'), (303, 'D'), (304, 'D'), (305, 'D'),

(101, 'G'), (102, 'G'), (103, 'G'), (104, 'G'), (105, 'G'),
(201, 'G'), (202, 'G'), (203, 'G'), (204, 'G'), (205, 'G'),
(301, 'G'), (302, 'G'), (303, 'G'), (304, 'G'), (305, 'G');

alter table department
drop column st_date ;

insert into department (ID,nam_dep)
values (1, 'Artificial Intelligence'),
(2, 'Cybersecurity'),
(3, 'Data Science'),
(4, 'Mechatronics'),
(5, 'Autotronics'),
(6, 'Apparel & Garments');

insert into students(ID_st,FS_name,LS_name,age,Grade,Email,Address,money,dep_st,phone)
values
(1, 'Ibrahim', 'Ramzy Ibrahim Abdelhay Atia', 19, '2', 'student1@hti.edu.eg', 'Cairo', 15000.0, 'Artificial Intelligence', '01048291038'),
(2, 'Ibrahim', 'Essam Eldin Mohamed Elmarakby Ibrahim', 19, '2', 'student2@hti.edu.eg', 'Giza', 15000.0, 'Artificial Intelligence', '01129481023'),
(3, 'Ibrahim', 'Maged Nady Gad Said', 19, '2', 'student3@hti.edu.eg', 'Alexandria', 15000.0, 'Artificial Intelligence', '01293847102'),
(4, 'Ibrahim', 'Mohamed Ibrahim Mohamed Badr', 19, '2', 'student4@hti.edu.eg', 'Mansoura', 15000.0, 'Artificial Intelligence', '01593821049'),
(5, 'Ibrahim', 'Mostafa Ibrahim Sayed Morsi', 19, '2', 'student5@hti.edu.eg', 'Tanta', 15000.0, 'Artificial Intelligence', '01038472910'),
(6, 'Ahmed', 'Mohamed Hashem Ali Mohamed', 19, '2', 'student6@hti.edu.eg', 'Zagazig', 15000.0, 'Artificial Intelligence', '01183920183'),
(7, 'Ahmed', 'Ibrahim Abdelhakim Attallah', 19, '2', 'student7@hti.edu.eg', 'Ismailia', 15000.0, 'Artificial Intelligence', '01239485012'),
(8, 'Ahmed', 'Osama Elsayed Ibrahim Soliman', 19, '2', 'student8@hti.edu.eg', 'Aswan', 15000.0, 'Artificial Intelligence', '01538201928'),
(9, 'Ahmed', 'Elsayed Shehat Ahmed Salem', 19, '2', 'student9@hti.edu.eg', 'Luxor', 15000.0, 'Artificial Intelligence', '01029384756'),
(10, 'Ahmed', 'Badr Ahmed Mohamed', 19, '2', 'student10@hti.edu.eg', 'Assiut', 15000.0, 'Artificial Intelligence', '01192837465'),
(11, 'Ahmed', 'Higazy Gamil Higazy Abdellatif', 19, '2', 'student11@hti.edu.eg', 'Fayoum', 15000.0, 'Artificial Intelligence', '01210293847'),
(12, 'Ahmed', 'Khaled Mohamed Nabil Mohamed Afify', 19, '2', 'student12@hti.edu.eg', 'Beni Suef', 15000.0, 'Artificial Intelligence', '01584930219'),
(13, 'Ahmed', 'Raafat Hamed Mohamed Hamed', 19, '2', 'student13@hti.edu.eg', 'Minia', 15000.0, 'Artificial Intelligence', '01059483021'),
(14, 'Ahmed', 'Ramadan Abdelrazek Abdelaziz', 19, '2', 'student14@hti.edu.eg', 'Sohag', 15000.0, 'Artificial Intelligence', '01138291048'),
(15, 'Ahmed', 'Sameh Elsayed Abdelsalam', 19, '2', 'student15@hti.edu.eg', 'Qena', 15000.0, 'Artificial Intelligence', '01248392019'),
(16, 'Ahmed', 'Sayed Ibrahim Ibrahim Elshershaby', 19, '2', 'student16@hti.edu.eg', 'Port Said', 15000.0, 'Artificial Intelligence', '01529384710'),
(17, 'Ahmed', 'Salah Ali Ali Mahmoud Elabd', 19, '2', 'student17@hti.edu.eg', 'Suez', 15000.0, 'Artificial Intelligence', '01019283746'),
(18, 'Ahmed', 'Abdelhamid Abdelfattah Abdelhamid El', 19, '2', 'student18@hti.edu.eg', 'Damietta', 15000.0, 'Artificial Intelligence', '01148392018'),
(19, 'Ahmed', 'Abdelbaset Ghareeb Ali Elnemis', 19, '2', 'student19@hti.edu.eg', 'Damanhour', 15000.0, 'Artificial Intelligence', '01259483019'),
(20, 'Ahmed', 'Abdelfattah Ahmed Abdelfattah Ahmed', 19, '2', 'student20@hti.edu.eg', 'Banha', 15000.0, 'Artificial Intelligence', '01539201847'),
(21, 'Ahmed', 'Abdallah Mostafa Mohamed Mostafa', 19, '2', 'student21@hti.edu.eg', 'Shibin El Kom', 15000.0, 'Artificial Intelligence', '01084930218'),
(22, 'Ahmed', 'Abdo Mohamed Mostafa', 19, '2', 'student22@hti.edu.eg', 'Kafr El Sheikh', 15000.0, 'Artificial Intelligence', '01129384756'),
(23, 'Ahmed', 'Essam Ibrahim Amin', 19, '2', 'student23@hti.edu.eg', 'Cairo', 15000.0, 'Artificial Intelligence', '01219283746'),
(24, 'Ahmed', 'Ali Eltehamy Ali Eltehamy', 19, '2', 'student24@hti.edu.eg', 'Giza', 15000.0, 'Artificial Intelligence', '01548392019'),
(25, 'Ahmed', 'Magdy Sobhy Salem Soliman', 19, '2', 'student25@hti.edu.eg', 'Alexandria', 15000.0, 'Artificial Intelligence', '01039284756'),
(26, 'Ahmed', 'Mohamed Aboulkheir Aboulkheir Serag', 19, '2', 'student26@hti.edu.eg', 'Mansoura', 15000.0, 'Artificial Intelligence', '01159483021'),
(27, 'Ahmed', 'Mohamed Ahmed Hussein Abdelhalim', 19, '2', 'student27@hti.edu.eg', 'Tanta', 15000.0, 'Artificial Intelligence', '01283947102'),
(28, 'Ahmed', 'Mohamed Elsayed Meshaly Selim', 19, '2', 'student28@hti.edu.eg', 'Zagazig', 15000.0, 'Artificial Intelligence', '01510293847'),
(29, 'Ahmed', 'Mohamed Elsayed Osman Hassan Elsheairy', 19, '2', 'student29@hti.edu.eg', 'Ismailia', 15000.0, 'Artificial Intelligence', '01029384710'),
(30, 'Ahmed', 'Mohamed Hassanein Ahmed', 19, '2', 'student30@hti.edu.eg', 'Aswan', 15000.0, 'Artificial Intelligence', '01138472910'),
(31, 'Ahmed', 'Mohamed Hassan Ibrahim Afify', 19, '2', 'student31@hti.edu.eg', 'Luxor', 15000.0, 'Artificial Intelligence', '01249382019'),
(32, 'Ahmed', 'Mohamed Zidan Khalf', 19, '2', 'student32@hti.edu.eg', 'Assiut', 15000.0, 'Artificial Intelligence', '01559483021'),
(33, 'Ahmed', 'Mohamed Abdallah Abdelaziz Elgohary', 19, '2', 'student33@hti.edu.eg', 'Fayoum', 15000.0, 'Artificial Intelligence', '01069384710'),
(34, 'Ahmed', 'Mohamed Abdelmonem Abdelsobour', 19, '2', 'student34@hti.edu.eg', 'Beni Suef', 15000.0, 'Artificial Intelligence', '01178493021'),
(35, 'Ahmed', 'Mohamed Mahmoud Abdelkhalek', 19, '2', 'student35@hti.edu.eg', 'Minia', 15000.0, 'Artificial Intelligence', '01289384710'),
(36, 'Ahmed', 'Mohamed Mounir Mohamed', 19, '2', 'student36@hti.edu.eg', 'Sohag', 15000.0, 'Artificial Intelligence', '01598347102'),
(37, 'Ahmed', 'Mostafa Kamel Elsayed', 19, '2', 'student37@hti.edu.eg', 'Qena', 15000.0, 'Artificial Intelligence', '01010293847'),
(38, 'Ahmed', 'Nasser Mohamed Elkhalayt', 19, '2', 'student38@hti.edu.eg', 'Port Said', 15000.0, 'Artificial Intelligence', '01121029384'),
(39, 'Ahmed', 'Hesham Mahmoud Hammouda Hassanein', 19, '2', 'student39@hti.edu.eg', 'Suez', 15000.0, 'Artificial Intelligence', '01232102938'),
(40, 'Ahmed', 'Wael Rabie Shaaban Ramadan', 19, '2', 'student40@hti.edu.eg', 'Damietta', 15000.0, 'Artificial Intelligence', '01543210293'),
(41, 'Adam', 'Azim Mostafa Ahmed Ibrahim', 19, '2', 'student41@hti.edu.eg', 'Cairo', 15000.0, 'Artificial Intelligence', '01054321029'),
(42, 'Adham', 'Elamir Ahmed Ismail', 19, '2', 'student42@hti.edu.eg', 'Giza', 15000.0, 'Artificial Intelligence', '01165432102'),
(43, 'Adham', 'Salem Shehata Sweify Salem', 19, '2', 'student43@hti.edu.eg', 'Alexandria', 15000.0, 'Artificial Intelligence', '01276543210'),
(44, 'Adham', 'Mohamed Abdelmonem Abdelrahman Shehata', 19, '2', 'student44@hti.edu.eg', 'Mansoura', 15000.0, 'Artificial Intelligence', '01587654321'),
(45, 'Osama', 'Habib Samer Ahmed', 19, '2', 'student45@hti.edu.eg', 'Tanta', 15000.0, 'Artificial Intelligence', '01098765432'),
(46, 'Osama', 'Shaaban Ibrahim Mahmoud Awad', 19, '2', 'student46@hti.edu.eg', 'Zagazig', 15000.0, 'Artificial Intelligence', '01119283746'),
(47, 'Osama', 'Mohamed Fayez Abdelrahman', 19, '2', 'student47@hti.edu.eg', 'Ismailia', 15000.0, 'Artificial Intelligence', '01220394857'),
(48, 'Ester', 'Medhat Gamal Gabrail', 19, '2', 'student48@hti.edu.eg', 'Aswan', 15000.0, 'Artificial Intelligence', '01531405968'),
(49, 'Steven', 'Girgis Emil Shawky Girgis', 19, '2', 'student49@hti.edu.eg', 'Luxor', 15000.0, 'Artificial Intelligence', '01042516079'),
(50, 'Ishak', 'Rashad Kamal Soliman Qaldas', 19, '2', 'student50@hti.edu.eg', 'Assiut', 15000.0, 'Artificial Intelligence', '01153627180'),
(51, 'Esraa', 'Ibrahim Abdelrahim Mohamedin Ahmed', 19, '2', 'student51@hti.edu.eg', 'Cairo', 15000.0, 'Artificial Intelligence', '01038472910'),
(52, 'Esraa', 'Bashir Mahmoud Abdallah', 19, '2', 'student52@hti.edu.eg', 'Giza', 15000.0, 'Artificial Intelligence', '01129384756'),
(53, 'Esraa', 'Hassan Farouk Elsayed', 19, '2', 'student53@hti.edu.eg', 'Alexandria', 15000.0, 'Artificial Intelligence', '01219283746'),
(54, 'Esraa', 'Hesham Hassan Abdallah Mohamed', 19, '2', 'student54@hti.edu.eg', 'Mansoura', 15000.0, 'Artificial Intelligence', '01548392019'),
(55, 'Eslam', 'Ahmed Ali Hassan Elgharyany', 19, '2', 'student55@hti.edu.eg', 'Tanta', 15000.0, 'Artificial Intelligence', '01039284756'),
(56, 'Eslam', 'Ayman Aziz Eldin Seddik', 19, '2', 'student56@hti.edu.eg', 'Zagazig', 15000.0, 'Artificial Intelligence', '01159483021'),
(57, 'Eslam', 'Sobhy Momen Abdelghany Khozeim', 19, '2', 'student57@hti.edu.eg', 'Ismailia', 15000.0, 'Artificial Intelligence', '01283947102'),
(58, 'Eslam', 'Ali Abdelghany Ali', 19, '2', 'student58@hti.edu.eg', 'Aswan', 15000.0, 'Artificial Intelligence', '01510293847'),
(59, 'Eslam', 'Mohamed Fathy Mohamed', 19, '2', 'student59@hti.edu.eg', 'Luxor', 15000.0, 'Artificial Intelligence', '01029384710'),
(60, 'Eslam', 'Mahmoud Meshaly Sharaf Eldin', 19, '2', 'student60@hti.edu.eg', 'Assiut', 15000.0, 'Artificial Intelligence', '01138472910'),
(61, 'Eslam', 'Hany Mohamed Ahmed Mohamed', 19, '2', 'student61@hti.edu.eg', 'Fayoum', 15000.0, 'Artificial Intelligence', '01249382019'),
(62, 'Asmaa', 'Ahmed Elsayed Abdelfattah', 19, '2', 'student62@hti.edu.eg', 'Beni Suef', 15000.0, 'Artificial Intelligence', '01559483021'),
(63, 'Asmaa', 'Reda Mohamed Ibrahim Sokran', 19, '2', 'student63@hti.edu.eg', 'Minia', 15000.0, 'Artificial Intelligence', '01069384710'),
(64, 'Asmaa', 'Mounir Salama Abourizk', 19, '2', 'student64@hti.edu.eg', 'Sohag', 15000.0, 'Artificial Intelligence', '01178493021'),
(65, 'Ismail', 'Ragab Abdelhady Abdelkader Ramadan', 19, '2', 'student65@hti.edu.eg', 'Qena', 15000.0, 'Artificial Intelligence', '01289384710'),
(66, 'Aktham', 'Mohamed Abdelsamie Mohamed Abbas', 19, '2', 'student66@hti.edu.eg', 'Port Said', 15000.0, 'Artificial Intelligence', '01598347102'),
(67, 'Akram', 'Hashem Mohamed Elmahdi Ahmed Salem', 19, '2', 'student67@hti.edu.eg', 'Suez', 15000.0, 'Artificial Intelligence', '01010293847'),
(68, 'Alaa', 'Ahmed Mohamed Abdelaziz', 19, '2', 'student68@hti.edu.eg', 'Damietta', 15000.0, 'Artificial Intelligence', '01121029384'),
(69, 'Alaa', 'Abdelrahman Ali Mohamed Ibrahim', 19, '2', 'student69@hti.edu.eg', 'Damanhour', 15000.0, 'Artificial Intelligence', '01232102938'),
(70, 'Alaa', 'Mohamed Abdelaty Ibrahim', 19, '2', 'student70@hti.edu.eg', 'Banha', 15000.0, 'Artificial Intelligence', '01543210293'),
(71, 'Elrawy', 'Ashraf Mohamed Ali Elrawy', 19, '2', 'student71@hti.edu.eg', 'Shibin El Kom', 15000.0, 'Artificial Intelligence', '01054321029'),
(72, 'Elzahraa', 'Amgad Abdelmajeed Ahmed Elgerf', 19, '2', 'student72@hti.edu.eg', 'Kafr El Sheikh', 15000.0, 'Artificial Intelligence', '01165432102'),
(73, 'Elsayed', 'Mohamed Elsayed Mohamed Gadallah', 19, '2', 'student73@hti.edu.eg', 'Cairo', 15000.0, 'Artificial Intelligence', '01276543210'),
(74, 'Elsayed', 'Wael Elsayed Mohamed Elghoraby', 19, '2', 'student74@hti.edu.eg', 'Giza', 15000.0, 'Artificial Intelligence', '01587654321'),
(75, 'Alsafi', 'Mohamed Alsafi Abdelfattah Mohamed', 19, '2', 'student75@hti.edu.eg', 'Alexandria', 15000.0, 'Artificial Intelligence', '01098765432'),
(76, 'Almoatasem', 'Billah Adel Sobhy Badawy', 19, '2', 'student76@hti.edu.eg', 'Mansoura', 15000.0, 'Artificial Intelligence', '01119283746'),
(77, 'Amal', 'Reda Kamal Dahshan', 19, '2', 'student77@hti.edu.eg', 'Tanta', 15000.0, 'Artificial Intelligence', '01220394857'),
(78, 'Amal', 'Mohamed Sayed Allam Metwally', 19, '2', 'student78@hti.edu.eg', 'Zagazig', 15000.0, 'Artificial Intelligence', '01531405968'),
(79, 'Omnia', 'Ehab Fouad Mohamed Elgazzar', 19, '2', 'student79@hti.edu.eg', 'Ismailia', 15000.0, 'Artificial Intelligence', '01042516079'),
(80, 'Omnia', 'Khaled Abdallah Abdelghany', 19, '2', 'student80@hti.edu.eg', 'Aswan', 15000.0, 'Artificial Intelligence', '01153627180'),
(81, 'Omnia', 'Sobhy Ahmed Mostafa Mohamed', 19, '2', 'student81@hti.edu.eg', 'Luxor', 15000.0, 'Artificial Intelligence', '01048291038'),
(82, 'Omnia', 'Alaa Eldin Hamed Mohamed Abdelrazek', 19, '2', 'student82@hti.edu.eg', 'Assiut', 15000.0, 'Artificial Intelligence', '01129481023'),
(83, 'Omnia', 'Mohamed Khalifa Mohamed', 19, '2', 'student83@hti.edu.eg', 'Fayoum', 15000.0, 'Artificial Intelligence', '01293847102'),
(84, 'Amir', 'Ayman Adly Tophilis', 19, '2', 'student84@hti.edu.eg', 'Beni Suef', 15000.0, 'Artificial Intelligence', '01593821049'),
(85, 'Amira', 'Ahmed Kassem Elsayed Meshe', 19, '2', 'student85@hti.edu.eg', 'Minia', 15000.0, 'Artificial Intelligence', '01038472910'),
(86, 'Amira', 'Abdallah Badawy Hassan', 19, '2', 'student86@hti.edu.eg', 'Sohag', 15000.0, 'Artificial Intelligence', '01183920183'),
(87, 'Amira', 'Waheed Atef Khalfallah', 19, '2', 'student87@hti.edu.eg', 'Qena', 15000.0, 'Artificial Intelligence', '01239485012'),
(88, 'Ayat', 'Ahmed Elsaid Mohamed Moussa Khater', 19, '2', 'student88@hti.edu.eg', 'Port Said', 15000.0, 'Artificial Intelligence', '01538201928'),
(89, 'Aya', 'Khaled Hosseini Abdelkhalek Abdelmaksoud', 19, '2', 'student89@hti.edu.eg', 'Suez', 15000.0, 'Artificial Intelligence', '01029384756'),
(90, 'Irene', 'Boulos Maurice Ars Krious', 19, '2', 'student90@hti.edu.eg', 'Damietta', 15000.0, 'Artificial Intelligence', '01192837465'),
(91, 'Efifat', 'Amin Ibrahim Soliman', 19, '3', 'student91@hti.edu.eg', 'Damanhour', 15000.0, 'Artificial Intelligence', '01210293847'),
(92, 'Eman', 'Osama Mahdy Elbaily', 19, '3', 'student92@hti.edu.eg', 'Banha', 15000.0, 'Artificial Intelligence', '01584930219'),
(93, 'Eman', 'Abdelaziz Fakhry Abdelaziz Mohamed', 19, '3', 'student93@hti.edu.eg', 'Shibin El Kom', 15000.0, 'Artificial Intelligence', '01059483021'),
(94, 'Eman', 'Masoud Hamed Abdelaty', 19, '3', 'student94@hti.edu.eg', 'Kafr El Sheikh', 15000.0, 'Artificial Intelligence', '01138291048'),
(95, 'Eman', 'Hesham Mohamed Hassan', 19, '3', 'student95@hti.edu.eg', 'Cairo', 15000.0, 'Artificial Intelligence', '01248392019'),
(96, 'Ayman', 'Essam Mohamed Obeid', 19, '3', 'student96@hti.edu.eg', 'Giza', 15000.0, 'Artificial Intelligence', '01529384710'),
(97, 'Aya', 'Ahmed Abdallah Abdelgawad Aboueleinin', 19, '3', 'student97@hti.edu.eg', 'Alexandria', 15000.0, 'Artificial Intelligence', '01019283746'),
(98, 'Aya', 'Samir Mostafa Elsayed Hassan', 19, '3', 'student98@hti.edu.eg', 'Mansoura', 15000.0, 'Artificial Intelligence', '01148392018'),
(99, 'Aya', 'Atef Hassan Salem Khalil', 19, '3', 'student99@hti.edu.eg', 'Tanta', 15000.0, 'Artificial Intelligence', '01259483019'),
(100, 'Aya', 'Mohamed Sobhy Basyouni Mohamed', 19, '3', 'student100@hti.edu.eg', 'Zagazig', 15000.0, 'Artificial Intelligence', '01539201847'),
(101, 'Aya', 'Mahmoud Hussein Abdelwahab Abdelgawad', 19, '2', 'student101@hti.edu.eg', 'Cairo', 15000.0, 'Artificial Intelligence', '01019283746'),
(102, 'Ahmed', 'Raafat Mohamed Ibrahim', 19, '2', 'student102@hti.edu.eg', 'Giza', 15000.0, 'Artificial Intelligence', '01128394756'),
(103, 'Ahmed', 'Mohamed Ahmed Ghanem', 19, '2', 'student103@hti.edu.eg', 'Alexandria', 15000.0, 'Artificial Intelligence', '01237485960'),
(104, 'Omnia', 'Ahmed Mohamed Ahmed Shwina', 19, '2', 'student104@hti.edu.eg', 'Mansoura', 15000.0, 'Artificial Intelligence', '01546573829'),
(105, 'Patrick', 'Ehab Emannouil Habib', 19, '2', 'student105@hti.edu.eg', 'Tanta', 15000.0, 'Artificial Intelligence', '01057684930'),
(106, 'Bafly', 'Girgis Saleh Nabih', 19, '2', 'student106@hti.edu.eg', 'Zagazig', 15000.0, 'Artificial Intelligence', '01168795041'),
(107, 'Badr Eldin', 'Emad Moawad Hussein', 19, '2', 'student107@hti.edu.eg', 'Ismailia', 15000.0, 'Artificial Intelligence', '01279806152'),
(108, 'Baraa', 'Elsayed Sobry Matrawy Khattab', 19, '2', 'student108@hti.edu.eg', 'Aswan', 15000.0, 'Artificial Intelligence', '01580917263'),
(109, 'Basmala', 'Akram Abdallah Mahmoud', 19, '2', 'student109@hti.edu.eg', 'Luxor', 15000.0, 'Artificial Intelligence', '01091028374'),
(110, 'Basmala', 'Ahmed Ismail Aliwa', 19, '2', 'student110@hti.edu.eg', 'Assiut', 15000.0, 'Artificial Intelligence', '01102139485'),
(111, 'Basmala', 'Ahmed Mohamed Elbaz Abdelbasir Ahmed', 19, '2', 'student111@hti.edu.eg', 'Fayoum', 15000.0, 'Artificial Intelligence', '01213240596'),
(112, 'Basmala', 'Ahmed Mostafa Abdelkawy Abdelrahman', 19, '2', 'student112@hti.edu.eg', 'Beni Suef', 15000.0, 'Artificial Intelligence', '01524351607'),
(113, 'Basmala', 'Ahmed Mahdy Elshahat Elhusseiny', 19, '2', 'student113@hti.edu.eg', 'Minia', 15000.0, 'Artificial Intelligence', '01035462718'),
(114, 'Basmala', 'Elsayed Saleh Saleh', 19, '2', 'student114@hti.edu.eg', 'Sohag', 15000.0, 'Artificial Intelligence', '01146573829'),
(115, 'Basmala', 'Gamal Rizk Sarhan', 19, '2', 'student115@hti.edu.eg', 'Qena', 15000.0, 'Artificial Intelligence', '01257684930'),
(116, 'Basmala', 'Hamada Mostafa Abdelaziz', 19, '2', 'student116@hti.edu.eg', 'Port Said', 15000.0, 'Artificial Intelligence', '01568795041'),
(117, 'Basmala', 'Khaled Samir Mohamed Elsayed', 19, '2', 'student117@hti.edu.eg', 'Suez', 15000.0, 'Artificial Intelligence', '01079806152'),
(118, 'Basmala', 'Syed Dayfallah Abdelhakim', 19, '2', 'student118@hti.edu.eg', 'Damietta', 15000.0, 'Artificial Intelligence', '01180917263'),
(119, 'Basmala', 'Amr Araby Syed', 19, '2', 'student119@hti.edu.eg', 'Damanhour', 15000.0, 'Artificial Intelligence', '01291028374'),
(120, 'Basmala', 'Amr Mohamed Hassan', 19, '2', 'student120@hti.edu.eg', 'Banha', 15000.0, 'Artificial Intelligence', '01502139485'),
(121, 'Basmala', 'Karam Mahmoud Ahmed', 19, '2', 'student121@hti.edu.eg', 'Shibin El Kom', 15000.0, 'Artificial Intelligence', '01013240596'),
(122, 'Basant', 'Abdelmajeed Elmetwally Abdo Metwally Melh', 19, '2', 'student122@hti.edu.eg', 'Kafr El Sheikh', 15000.0, 'Artificial Intelligence', '01124351607'),
(123, 'Bilal', 'Tamer Mohamed Fouad Abou Raya', 19, '2', 'student123@hti.edu.eg', 'Cairo', 15000.0, 'Artificial Intelligence', '01235462718'),
(124, 'Bilal', 'Salem Salama Mohamed Salem', 19, '2', 'student124@hti.edu.eg', 'Giza', 15000.0, 'Artificial Intelligence', '01546573829'),
(125, 'Bilal', 'Mohamed Khaled Hassan Fadl', 19, '2', 'student125@hti.edu.eg', 'Alexandria', 15000.0, 'Artificial Intelligence', '01057684930'),
(126, 'Bilal', 'Mostafa Imam Ahmed Ahmed', 19, '2', 'student126@hti.edu.eg', 'Mansoura', 15000.0, 'Artificial Intelligence', '01168795041'),
(127, 'Tasleem', 'Fahmy Ezzeldin Mohamed', 19, '2', 'student127@hti.edu.eg', 'Tanta', 15000.0, 'Artificial Intelligence', '01279806152'),
(128, 'Nafi', 'Nabil Ahmed Ibrahim', 19, '2', 'student128@hti.edu.eg', 'Zagazig', 15000.0, 'Artificial Intelligence', '01580917263'),
(129, 'Girgis', 'Yasser Nasehy Mosaad', 19, '2', 'student129@hti.edu.eg', 'Ismailia', 15000.0, 'Artificial Intelligence', '01091028374'),
(130, 'Gomaa', 'Saeed Gomaa Taha', 19, '2', 'student130@hti.edu.eg', 'Aswan', 15000.0, 'Artificial Intelligence', '01102139485'),
(131, 'Gamil', 'Mohamed Gamil Ahmed Ahmed Moharram', 19, '2', 'student131@hti.edu.eg', 'Luxor', 15000.0, 'Artificial Intelligence', '01213240596'),
(132, 'Jannat', 'Mostafa Rizk Mohamed Shahin', 19, '2', 'student132@hti.edu.eg', 'Assiut', 15000.0, 'Artificial Intelligence', '01524351607'),
(133, 'Ganna', 'Ramadan Abdelfattah Hassan Ali', 19, '2', 'student133@hti.edu.eg', 'Fayoum', 15000.0, 'Artificial Intelligence', '01035462718'),
(134, 'Ganna', 'Abdelaziz Ali Abdelaziz Mahmoud', 19, '2', 'student134@hti.edu.eg', 'Beni Suef', 15000.0, 'Artificial Intelligence', '01146573829'),
(135, 'Jana', 'Abdelghany Ahmed Ibrahim Ahmed', 19, '2', 'student135@hti.edu.eg', 'Minia', 15000.0, 'Artificial Intelligence', '01257684930'),
(136, 'Jana', 'Mohamed Abdelkawy Ahmed Hammad', 19, '2', 'student136@hti.edu.eg', 'Sohag', 15000.0, 'Artificial Intelligence', '01568795041'),
(137, 'Jovany', 'Emad Sedqy Barnaba', 19, '2', 'student137@hti.edu.eg', 'Qena', 15000.0, 'Artificial Intelligence', '01079806152'),
(138, 'Hazem', 'Hassan Mostafa Zaki Mohamed', 19, '2', 'student138@hti.edu.eg', 'Port Said', 15000.0, 'Artificial Intelligence', '01180917263'),
(139, 'Hazem', 'Taha Abbas Taha Makky', 19, '2', 'student139@hti.edu.eg', 'Suez', 15000.0, 'Artificial Intelligence', '01291028374'),
(140, 'Hazem', 'Mohamed Ezzeldin Mohamed', 19, '2', 'student140@hti.edu.eg', 'Damietta', 15000.0, 'Artificial Intelligence', '01502139485'),
(141, 'Habiba', 'Mahmoud Sobry Mahmoud Elshafie', 19, '2', 'student141@hti.edu.eg', 'Damanhour', 15000.0, 'Artificial Intelligence', '01013240596'),
(142, 'Habiba', 'Ahmed Mohamed Abdelmaksoud Soliman', 19, '2', 'student142@hti.edu.eg', 'Banha', 15000.0, 'Artificial Intelligence', '01124351607'),
(143, 'Habiba', 'Ahmed Mohamed Atta', 19, '2', 'student143@hti.edu.eg', 'Shibin El Kom', 15000.0, 'Artificial Intelligence', '01235462718'),
(144, 'Habiba', 'Anwar Abdelgawad Abdelmaksoud Elfiky', 19, '2', 'student144@hti.edu.eg', 'Kafr El Sheikh', 15000.0, 'Artificial Intelligence', '01546573829'),
(145, 'Habiba', 'Tamer Ali Saad', 19, '2', 'student145@hti.edu.eg', 'Cairo', 15000.0, 'Artificial Intelligence', '01057684930'),
(146, 'Habiba', 'Hamdy Ali Hassan Ahmed', 19, '2', 'student146@hti.edu.eg', 'Giza', 15000.0, 'Artificial Intelligence', '01168795041'),
(147, 'Habiba', 'Hameed Abdeltekky Younis Atia', 19, '2', 'student147@hti.edu.eg', 'Alexandria', 15000.0, 'Artificial Intelligence', '01279806152'),
(148, 'Habiba', 'Khaled Eid Enany Elsaidhy', 19, '2', 'student148@hti.edu.eg', 'Mansoura', 15000.0, 'Artificial Intelligence', '01580917263'),
(149, 'Habiba', 'Adel Ali Mohamed', 19, '2', 'student149@hti.edu.eg', 'Tanta', 15000.0, 'Artificial Intelligence', '01091028374'),
(150, 'Habiba', 'Alaaeldin Ismail Abdelkader', 19, '2', 'student150@hti.edu.eg', 'Zagazig', 15000.0, 'Artificial Intelligence', '01102139485'),
(151, 'Habiba', 'Naser Mahmoud Ibrahim', 19, '2', 'student151@hti.edu.eg', 'Cairo', 0.0, 'Artificial Intelligence', '01011223344'),
(152, 'Habiba', 'Hany Saeed Abdallah Mokarrab', 19, '2', 'student152@hti.edu.eg', 'Giza', 0.0, 'Artificial Intelligence', '01122334455'),
(153, 'Hozayfa', 'Mohamed Hussein Tawfik', 19, '2', 'student153@hti.edu.eg', 'Alexandria', 0.0, 'Artificial Intelligence', '01233445566'),
(154, 'Hossam', 'Ahmed Mahmoud Mohamed Atia', 19, '2', 'student154@hti.edu.eg', 'Mansoura', 0.0, 'Artificial Intelligence', '01544556677'),
(155, 'Hassan', 'Osama Ahmed Hassan Ali', 19, '2', 'student155@hti.edu.eg', 'Tanta', 15000.0, 'Artificial Intelligence', '01055667788'),
(156, 'Hassan', 'Hussein Desouky Taha Abou El-Ela', 19, '2', 'student156@hti.edu.eg', 'Zagazig', 15000.0, 'Artificial Intelligence', '01166778899'),
(157, 'Hassan', 'Ramadan Mohamed Mleem Mahmoud', 19, '2', 'student157@hti.edu.eg', 'Ismailia', 15000.0, 'Artificial Intelligence', '01277889900'),
(158, 'Hassan', 'Ammar Mohamed Mohamed', 19, '2', 'student158@hti.edu.eg', 'Aswan', 15000.0, 'Artificial Intelligence', '01588990011'),
(159, 'Hosny', 'Mohamed Hosny Hassan', 19, '2', 'student159@hti.edu.eg', 'Luxor', 15000.0, 'Artificial Intelligence', '01099001122'),
(160, 'Hussein', 'Khaled Hussein Saudi', 19, '2', 'student160@hti.edu.eg', 'Assiut', 15000.0, 'Artificial Intelligence', '01100112233'),
(161, 'Hussein', 'Ramadan Mohamed Mleem Mahmoud', 19, '2', 'student161@hti.edu.eg', 'Fayoum', 15000.0, 'Artificial Intelligence', '01211223344'),
(162, 'Hafsa', 'Haitham Tawfik Mohamed Tawfik', 19, '2', 'student162@hti.edu.eg', 'Beni Suef', 15000.0, 'Artificial Intelligence', '01522334455'),
(163, 'Haleem', 'Zakaria Haleem Basha', 19, '2', 'student163@hti.edu.eg', 'Minia', 15000.0, 'Artificial Intelligence', '01033445566'),
(164, 'Hamza', 'Mohamed Ali Abdelfattah Abdelbaky', 19, '2', 'student164@hti.edu.eg', 'Sohag', 15000.0, 'Artificial Intelligence', '01144556677'),
(165, 'Haneen', 'Ahmed Ali Sayed Ibrahim', 19, '2', 'student165@hti.edu.eg', 'Qena', 15000.0, 'Artificial Intelligence', '01255667788'),
(166, 'Haneen', 'Basheer Kamal Abdelraouf Sayed Ahmed', 19, '2', 'student166@hti.edu.eg', 'Port Said', 15000.0, 'Artificial Intelligence', '01566778899'),
(167, 'Khaled', 'Ahmed Farouk Moally Khamees', 19, '2', 'student167@hti.edu.eg', 'Suez', 15000.0, 'Artificial Intelligence', '01077889900'),
(168, 'Khaled', 'Elsayed Mohamed Mohamed Ibrahim', 19, '2', 'student168@hti.edu.eg', 'Damietta', 15000.0, 'Artificial Intelligence', '01188990011'),
(169, 'Khaled', 'Ibrahim Mohamed Elsayed Ali', 19, '2', 'student169@hti.edu.eg', 'Damanhour', 15000.0, 'Artificial Intelligence', '01299001122'),
(170, 'Khaled', 'Abdelmajeed Gomaa Abdelrahman Abdelmajeed', 19, '2', 'student170@hti.edu.eg', 'Banha', 15000.0, 'Artificial Intelligence', '01500112233'),
(171, 'Khaled', 'Waleed Abdelwahab Mohamed Hassan', 19, '2', 'student171@hti.edu.eg', 'Shibin El Kom', 15000.0, 'Artificial Intelligence', '01011223344'),
(172, 'Dalia', 'Ragab Eissa Abdelsamie', 19, '2', 'student172@hti.edu.eg', 'Kafr El Sheikh', 15000.0, 'Artificial Intelligence', '01122334455'),
(173, 'Rania', 'Abdallah Mohamed Aboulmaaty', 19, '2', 'student173@hti.edu.eg', 'Cairo', 15000.0, 'Artificial Intelligence', '01233445566'),
(174, 'Rania', 'Kamal Hussein Ramadan Mohamed', 19, '2', 'student174@hti.edu.eg', 'Giza', 15000.0, 'Artificial Intelligence', '01544556677'),
(175, 'Rania', 'Mohamed Ali Mohamed Ali', 19, '2', 'student175@hti.edu.eg', 'Alexandria', 15000.0, 'Artificial Intelligence', '01055667788'),
(176, 'Retaj', 'Ahmed Mohamed Adel Aboulabbas Karem', 19, '2', 'student176@hti.edu.eg', 'Mansoura', 15000.0, 'Artificial Intelligence', '01166778899'),
(177, 'Rahma', 'Saeed Abdelraouf Fouda', 19, '2', 'student177@hti.edu.eg', 'Tanta', 15000.0, 'Artificial Intelligence', '01277889900'),
(178, 'Rahma', 'Mahmoud Samir Atia', 19, '2', 'student178@hti.edu.eg', 'Zagazig', 15000.0, 'Artificial Intelligence', '01588990011'),
(179, 'Rasha', 'Sameh Gaber Saber', 19, '2', 'student179@hti.edu.eg', 'Ismailia', 15000.0, 'Artificial Intelligence', '01099001122'),
(180, 'Rashad', 'Ahmed Mohamed Elsayed', 19, '2', 'student180@hti.edu.eg', 'Aswan', 15000.0, 'Artificial Intelligence', '01100112233'),
(181, 'Reda', 'Ibrahim Hamdy Abdelfattah', 19, '2', 'student181@hti.edu.eg', 'Luxor', 15000.0, 'Artificial Intelligence', '01211223344'),
(182, 'Radwa', 'Mohamed Ramadan Osman', 19, '2', 'student182@hti.edu.eg', 'Assiut', 15000.0, 'Artificial Intelligence', '01522334455'),
(183, 'Radwa', 'Ahmed Mohamed Sayed Ali', 19, '2', 'student183@hti.edu.eg', 'Fayoum', 15000.0, 'Artificial Intelligence', '01033445566'),
(184, 'Rokeia', 'Montaser Youssef Mubarak', 19, '2', 'student184@hti.edu.eg', 'Beni Suef', 15000.0, 'Artificial Intelligence', '01144556677'),
(185, 'Rawan', 'Elsayed Mohamed Elkholy', 19, '2', 'student185@hti.edu.eg', 'Minia', 15000.0, 'Artificial Intelligence', '01255667788'),
(186, 'Rawan', 'Mohamed Nabil Ibrahim Abdeldayem', 19, '2', 'student186@hti.edu.eg', 'Sohag', 15000.0, 'Artificial Intelligence', '01566778899'),
(187, 'Rawan', 'Mostafa Moharram Faheem', 19, '2', 'student187@hti.edu.eg', 'Qena', 15000.0, 'Artificial Intelligence', '01077889900'),
(188, 'Rawan', 'Nassar Mohamed Abdelwahab', 19, '2', 'student188@hti.edu.eg', 'Port Said', 15000.0, 'Artificial Intelligence', '01188990011'),
(189, 'Rosaline', 'Ayman Salib Seddik', 19, '2', 'student189@hti.edu.eg', 'Suez', 15000.0, 'Artificial Intelligence', '01299001122'),
(190, 'Romany', 'Zaghloul Saad Samouil Abdo', 19, '2', 'student190@hti.edu.eg', 'Damietta', 0.0, 'Artificial Intelligence', '01500112233'),
(191, 'Rowaida', 'Amir Ali Ahmed Radwan', 19, '2', 'student191@hti.edu.eg', 'Damanhour', 15000.0, 'Artificial Intelligence', '01011223344'),
(192, 'Roaa', 'Ashraf Saad Mohamed', 19, '2', 'student192@hti.edu.eg', 'Banha', 15000.0, 'Artificial Intelligence', '01122334455'),
(193, 'Reeham', 'Ibrahim Ramadan Sayed Ahmed Mohamed', 19, '2', 'student193@hti.edu.eg', 'Shibin El Kom', 15000.0, 'Artificial Intelligence', '01233445566'),
(194, 'Nagm Eldin', 'Shehata Mahmoud', 19, '2', 'student194@hti.edu.eg', 'Kafr El Sheikh', 15000.0, 'Artificial Intelligence', '01544556677'),
(195, 'Ziad', 'Ibrahim Hassan Hassan Darwish', 19, '2', 'student195@hti.edu.eg', 'Cairo', 0.0, 'Artificial Intelligence', '01055667788'),
(196, 'Ziad', 'Ahmed Mohamed Ahmed', 19, '2', 'student196@hti.edu.eg', 'Giza', 15000.0, 'Artificial Intelligence', '01166778899'),
(197, 'Ziad', 'Ashraf Abdellatif Ahmed', 19, '2', 'student197@hti.edu.eg', 'Alexandria', 15000.0, 'Artificial Intelligence', '01277889900'),
(198, 'Ziad', 'Ayman Elsayed Mohamed', 19, '2', 'student198@hti.edu.eg', 'Mansoura', 15000.0, 'Artificial Intelligence', '01588990011'),
(199, 'Ziad', 'Galal Amin Abdelazim', 19, '2', 'student199@hti.edu.eg', 'Tanta', 15000.0, 'Artificial Intelligence', '01099001122'),
(200, 'Ziad', 'Gamal Eldin Mahmoud Elsayed Agha', 19, '2', 'student200@hti.edu.eg', 'Zagazig', 15000.0, 'Artificial Intelligence', '01100112233'),
(201, 'Ziad', 'Radwan Abdallah Radwan', 19, '2', 'student201@hti.edu.eg', 'Cairo', 15000.0, 'Artificial Intelligence', '01012349876'),
(202, 'Ziad', 'Saeed Mohamed Abubakr Mohamed', 19, '2', 'student202@hti.edu.eg', 'Giza', 15000.0, 'Artificial Intelligence', '01123450987'),
(203, 'Ziad', 'Sayed Omar Qobeisy Omar', 19, '2', 'student203@hti.edu.eg', 'Alexandria', 15000.0, 'Artificial Intelligence', '01234561098'),
(204, 'Ziad', 'Tarek Mohamed Mohamed Ahmed Ali', 19, '2', 'student204@hti.edu.eg', 'Mansoura', 15000.0, 'Artificial Intelligence', '01545672109'),
(205, 'Ziad', 'Adel Mahmoud Awad Abdelwahab', 19, '2', 'student205@hti.edu.eg', 'Tanta', 15000.0, 'Artificial Intelligence', '01056783210'),
(206, 'Ziad', 'Abdelkarim Ahmed Behiry Ahmed', 19, '2', 'student206@hti.edu.eg', 'Zagazig', 15000.0, 'Artificial Intelligence', '01167894321'),
(207, 'Ziad', 'Obeid Mohamed Obeid Hegazy', 19, '2', 'student207@hti.edu.eg', 'Ismailia', 0.0, 'Artificial Intelligence', '01278905432'),
(208, 'Ziad', 'Amr Abdelmohsen Abdelghany Hussein', 19, '2', 'student208@hti.edu.eg', 'Aswan', 15000.0, 'Artificial Intelligence', '01589016543'),
(209, 'Ziad', 'Mohamed Salah Morsi', 19, '2', 'student209@hti.edu.eg', 'Luxor', 15000.0, 'Artificial Intelligence', '01090127654'),
(210, 'Ziad', 'Mohamed Abdeltawab Hussein', 19, '2', 'student210@hti.edu.eg', 'Assiut', 15000.0, 'Artificial Intelligence', '01101238765'),
(211, 'Ziad', 'Mohamed Abdellatif Faragalla Khalil', 19, '2', 'student211@hti.edu.eg', 'Fayoum', 15000.0, 'Artificial Intelligence', '01212349876'),
(212, 'Ziad', 'Mohamed Abdelmonem Hanafy', 19, '2', 'student212@hti.edu.eg', 'Beni Suef', 15000.0, 'Artificial Intelligence', '01523450987'),
(213, 'Ziad', 'Mohamed Mahmoud Mohamed', 19, '2', 'student213@hti.edu.eg', 'Minia', 15000.0, 'Artificial Intelligence', '01034561098'),
(214, 'Ziad', 'Wael Mohamed Abdellatif Salem', 19, '2', 'student214@hti.edu.eg', 'Sohag', 0.0, 'Artificial Intelligence', '01145672109'),
(215, 'Zeinab', 'Ibrahim Amin Sadek Rizk', 19, '2', 'student215@hti.edu.eg', 'Qena', 15000.0, 'Artificial Intelligence', '01256783210'),
(216, 'Zeinab', 'Elmorsy Hamed Elmorsy Ali Elgamal', 19, '2', 'student216@hti.edu.eg', 'Port Said', 15000.0, 'Artificial Intelligence', '01567894321'),
(217, 'Zeinab', 'Darwish Attia Darwish', 19, '2', 'student217@hti.edu.eg', 'Suez', 15000.0, 'Artificial Intelligence', '01078905432'),
(218, 'Zeinab', 'Adel Mahmoud Abdelnaeim', 19, '2', 'student218@hti.edu.eg', 'Damietta', 15000.0, 'Artificial Intelligence', '01189016543'),
(219, 'Sara', 'Ibrahim Ahmed Ibrahim Badawy', 19, '2', 'student219@hti.edu.eg', 'Damanhour', 15000.0, 'Artificial Intelligence', '01290127654'),
(220, 'Sara', 'Ahmed Hosny Mohamed Mohamed', 19, '2', 'student220@hti.edu.eg', 'Banha', 15000.0, 'Artificial Intelligence', '01501238765'),
(221, 'Sara', 'Tamer Mohamed Mohamed Abdelhalim', 19, '2', 'student221@hti.edu.eg', 'Shibin El Kom', 15000.0, 'Artificial Intelligence', '01012349876'),
(222, 'Sara', 'Hassan Mahdy Abdelbaky', 19, '2', 'student222@hti.edu.eg', 'Kafr El Sheikh', 15000.0, 'Artificial Intelligence', '01123450987'),
(223, 'Samer', 'Moharram Rabie Abdelrazek', 19, '2', 'student223@hti.edu.eg', 'Cairo', 15000.0, 'Artificial Intelligence', '01234561098'),
(224, 'Souad', 'Elsayed Nasr Nasr Mohamed Elaraby', 19, '2', 'student224@hti.edu.eg', 'Giza', 15000.0, 'Artificial Intelligence', '01545672109'),
(225, 'Saeed', 'Ramadan Saeed Awad Mohamed', 19, '2', 'student225@hti.edu.eg', 'Alexandria', 15000.0, 'Artificial Intelligence', '01056783210'),
(226, 'Salma', 'Ayman Obeid Mahmoud Selim', 19, '2', 'student226@hti.edu.eg', 'Mansoura', 0.0, 'Artificial Intelligence', '01167894321'),
(227, 'Salma', 'Hamada Mahmoud Hassan Ibrahim Gawad', 19, '2', 'student227@hti.edu.eg', 'Tanta', 15000.0, 'Artificial Intelligence', '01278905432'),
(228, 'Salma', 'Hamada Mostafa Riad Ali', 19, '2', 'student228@hti.edu.eg', 'Zagazig', 15000.0, 'Artificial Intelligence', '01589016543'),
(229, 'Salma', 'Reda Ahmed Abdelmottaleb', 19, '2', 'student229@hti.edu.eg', 'Ismailia', 15000.0, 'Artificial Intelligence', '01090127654'),
(230, 'Salma', 'Abbas Sobhy Abbas', 19, '2', 'student230@hti.edu.eg', 'Aswan', 15000.0, 'Artificial Intelligence', '01101238765'),
(231, 'Salma', 'Essam Hassan Abdelrahim Hussein', 19, '2', 'student231@hti.edu.eg', 'Luxor', 15000.0, 'Artificial Intelligence', '01212349876'),
(232, 'Salma', 'Emad Rizk Mohamed Sorour', 19, '2', 'student232@hti.edu.eg', 'Assiut', 15000.0, 'Artificial Intelligence', '01523450987'),
(233, 'Salma', 'Fahmy Mohamed Mohamed Hussein', 19, '2', 'student233@hti.edu.eg', 'Fayoum', 15000.0, 'Artificial Intelligence', '01034561098'),
(234, 'Salma', 'Mostafa Syed Mohamed Ali', 19, '2', 'student234@hti.edu.eg', 'Beni Suef', 15000.0, 'Artificial Intelligence', '01145672109'),
(235, 'Salma', 'Youssef Hassan Elsherbiny', 19, '2', 'student235@hti.edu.eg', 'Minia', 15000.0, 'Artificial Intelligence', '01256783210'),
(236, 'Salmy', 'Mohamed Abdelwahab Abdelkader', 19, '2', 'student236@hti.edu.eg', 'Sohag', 15000.0, 'Artificial Intelligence', '01567894321'),
(237, 'Sama', 'Antar Mahmoud Galal', 19, '2', 'student237@hti.edu.eg', 'Qena', 15000.0, 'Artificial Intelligence', '01078905432'),
(238, 'Samah', 'Tamer Mohamed Fathy Amin', 19, '2', 'student238@hti.edu.eg', 'Port Said', 15000.0, 'Artificial Intelligence', '01189016543'),
(239, 'Samar', 'Mahmoud Gouda Abdelazim', 19, '2', 'student239@hti.edu.eg', 'Suez', 15000.0, 'Artificial Intelligence', '01290127654'),
(240, 'Samir', 'Sameh Samir Ahmed Youssef', 19, '2', 'student240@hti.edu.eg', 'Damietta', 0.0, 'Artificial Intelligence', '01501238765'),
(241, 'Somaya', 'Reda Abdelstar Mohamed', 19, '2', 'student241@hti.edu.eg', 'Damanhour', 15000.0, 'Artificial Intelligence', '01012349876'),
(242, 'Sondos', 'Tarek Ahmed Syed', 19, '2', 'student242@hti.edu.eg', 'Banha', 15000.0, 'Artificial Intelligence', '01123450987'),
(243, 'Sondos', 'Mohamed Ragab Mohamed Eissa', 19, '2', 'student243@hti.edu.eg', 'Shibin El Kom', 15000.0, 'Artificial Intelligence', '01234561098'),
(244, 'Sondos', 'Mohamed Abdelsamie Abdelhalim Mahmoud', 19, '2', 'student244@hti.edu.eg', 'Kafr El Sheikh', 15000.0, 'Artificial Intelligence', '01545672109'),
(245, 'Seham', 'Sameh Ahmed Elmorsy Eltokhy', 19, '2', 'student245@hti.edu.eg', 'Cairo', 15000.0, 'Artificial Intelligence', '01056783210'),
(246, 'Seif', 'Ibrahim Ismail Ibrahim Helal', 19, '2', 'student246@hti.edu.eg', 'Giza', 15000.0, 'Artificial Intelligence', '01167894321'),
(247, 'Seif', 'Osama Fawzy Hassan', 19, '2', 'student247@hti.edu.eg', 'Alexandria', 15000.0, 'Artificial Intelligence', '01278905432'),
(248, 'Seif Eldin', 'Mohamed Hefny Abou Elenin', 19, '2', 'student248@hti.edu.eg', 'Mansoura', 15000.0, 'Artificial Intelligence', '01589016543'),
(249, 'Seif Allah', 'Mohamed Waheed Mohamed Daoud', 19, '2', 'student249@hti.edu.eg', 'Tanta', 15000.0, 'Artificial Intelligence', '01090127654'),
(250, 'Seif', 'Abdelrahman Samir Abdelrahman Abouzaid', 19, '2', 'student250@hti.edu.eg', 'Zagazig', 15000.0, 'Artificial Intelligence', '01101238765'),
(251, 'Seif', 'Mohamed Kamel Seif Sayed', 19, '2', 'student251@hti.edu.eg', 'Cairo', 15000.0, 'Artificial Intelligence', '01019283745'),
(252, 'Seif', 'Hany Mohamed Nageeb Abdelhalim', 19, '2', 'student252@hti.edu.eg', 'Giza', 15000.0, 'Artificial Intelligence', '01120394856'),
(253, 'Seif', 'Wael Abdelwahab Ali', 19, '2', 'student253@hti.edu.eg', 'Alexandria', 0.0, 'Artificial Intelligence', '01231405967'),
(254, 'Shady', 'Shokry Botros Mikhail Awad', 19, '2', 'student254@hti.edu.eg', 'Mansoura', 15000.0, 'Artificial Intelligence', '01542516078'),
(255, 'Shahanda', 'Ahmed Mohamed Abbas Ahmed', 19, '2', 'student255@hti.edu.eg', 'Tanta', 15000.0, 'Artificial Intelligence', '01053627189'),
(256, 'Shorouk', 'Maged Mansour Mahmoud Ahmed', 19, '2', 'student256@hti.edu.eg', 'Zagazig', 15000.0, 'Artificial Intelligence', '01164738290'),
(257, 'Shahd', 'Ibrahim Ali Ibrahim Elhweity', 19, '2', 'student257@hti.edu.eg', 'Ismailia', 15000.0, 'Artificial Intelligence', '01275849301'),
(258, 'Shahd', 'Ahmed Ibrahim Mohamed Elsawahly', 19, '2', 'student258@hti.edu.eg', 'Aswan', 15000.0, 'Artificial Intelligence', '01586950412'),
(259, 'Shahd', 'Ayman Mostafa Khalil', 19, '2', 'student259@hti.edu.eg', 'Luxor', 0.0, 'Artificial Intelligence', '01097061523'),
(260, 'Shahd', 'Hassan Reda Hassan Ali', 19, '2', 'student260@hti.edu.eg', 'Assiut', 15000.0, 'Artificial Intelligence', '01108172634'),
(261, 'Shahd', 'Khaled Mohamed Ahmed', 19, '2', 'student261@hti.edu.eg', 'Fayoum', 15000.0, 'Artificial Intelligence', '01219283745'),
(262, 'Shahd', 'Rady Elsayed Bokheit Oweida', 19, '2', 'student262@hti.edu.eg', 'Beni Suef', 15000.0, 'Artificial Intelligence', '01530394856'),
(263, 'Shahd', 'Saeed Saber Abdelmajeed', 19, '2', 'student263@hti.edu.eg', 'Minia', 15000.0, 'Artificial Intelligence', '01041405967'),
(264, 'Shahd', 'Salah Elayan Mohamed Abdelrahim', 19, '2', 'student264@hti.edu.eg', 'Sohag', 15000.0, 'Artificial Intelligence', '01152516078'),
(265, 'Shahd', 'Tarek Ibrahim Mahmoud Elsayed', 19, '2', 'student265@hti.edu.eg', 'Qena', 15000.0, 'Artificial Intelligence', '01263627189'),
(266, 'Shahd', 'Abdelbaset Mohamed Abdelbaset Ahmed', 19, '2', 'student266@hti.edu.eg', 'Port Said', 15000.0, 'Artificial Intelligence', '01574738290'),
(267, 'Shahd', 'Abdallah Ragab Mohamed Qarny', 19, '2', 'student267@hti.edu.eg', 'Suez', 0.0, 'Artificial Intelligence', '01085849301'),
(268, 'Shahd', 'Abdelmajeed Hassan Mahmoud Mohamed', 19, '2', 'student268@hti.edu.eg', 'Damietta', 15000.0, 'Artificial Intelligence', '01196950412'),
(269, 'Shahd', 'Ghanem Ali Abdelmonsef Hassan', 19, '2', 'student269@hti.edu.eg', 'Damanhour', 15000.0, 'Artificial Intelligence', '01207061523'),
(270, 'Shahd', 'Farahat Sayed Ahmed', 19, '2', 'student270@hti.edu.eg', 'Banha', 15000.0, 'Artificial Intelligence', '01518172634'),
(271, 'Shahd', 'Mostafa Oweis Fowly', 19, '2', 'student271@hti.edu.eg', 'Shibin El Kom', 15000.0, 'Artificial Intelligence', '01029283745'),
(272, 'Shahd', 'Waleed Adel Mohamed Hassan Shaker', 19, '2', 'student272@hti.edu.eg', 'Kafr El Sheikh', 15000.0, 'Artificial Intelligence', '01140394856'),
(273, 'Shahd', 'Yasser Abdelrahim Ahmed Hassanein', 19, '2', 'student273@hti.edu.eg', 'Cairo', 15000.0, 'Artificial Intelligence', '01251405967'),
(274, 'Shiamaa', 'Abdelmoatamed Ali Abdelmoatamed', 19, '2', 'student274@hti.edu.eg', 'Giza', 15000.0, 'Artificial Intelligence', '01562516078'),
(275, 'Shiamaa', 'Wael Ahmed Ammar', 19, '2', 'student275@hti.edu.eg', 'Alexandria', 0.0, 'Artificial Intelligence', '01073627189'),
(276, 'Saber', 'Ramadan Saber Gad Mostafa', 19, '2', 'student276@hti.edu.eg', 'Mansoura', 15000.0, 'Artificial Intelligence', '01184738290'),
(277, 'Saleh', 'Gamal Abdelhamid Saleh', 19, '2', 'student277@hti.edu.eg', 'Tanta', 15000.0, 'Artificial Intelligence', '01295849301'),
(278, 'Salah Eldin', 'Nasser Taha Mohamed Saleh', 19, '2', 'student278@hti.edu.eg', 'Zagazig', 15000.0, 'Artificial Intelligence', '01506950412'),
(279, 'Taher', 'Gamal Taher Elsayed', 19, '2', 'student279@hti.edu.eg', 'Ismailia', 15000.0, 'Artificial Intelligence', '01017061523'),
(280, 'Aabed', 'Mohamed Ahmed Mohamed', 19, '2', 'student280@hti.edu.eg', 'Aswan', 15000.0, 'Artificial Intelligence', '01128172634'),
(281, 'Abdelrahman', 'Ahmed Abdelhafeez Mostafa', 19, '2', 'student281@hti.edu.eg', 'Luxor', 15000.0, 'Artificial Intelligence', '01239283745'),
(282, 'Abdelrahman', 'Hussein Abdelkarim Raslan', 19, '2', 'student282@hti.edu.eg', 'Assiut', 15000.0, 'Artificial Intelligence', '01550394856'),
(283, 'Abdelrahman', 'Hamdy Mohamed Ahmed El-Leithy', 19, '2', 'student283@hti.edu.eg', 'Fayoum', 15000.0, 'Artificial Intelligence', '01061405967'),
(284, 'Abdelrahman', 'Adel Mohamed Abdelmaksoud Mohamed', 19, '2', 'student284@hti.edu.eg', 'Beni Suef', 0.0, 'Artificial Intelligence', '01172516078'),
(285, 'Abdelrahman', 'Magdy Helmy Gaber Ahmed', 19, '2', 'student285@hti.edu.eg', 'Minia', 15000.0, 'Artificial Intelligence', '01283627189'),
(286, 'Abdelrahim', 'Hussein Mohamed Elmodather', 19, '2', 'student286@hti.edu.eg', 'Sohag', 15000.0, 'Artificial Intelligence', '01594738290'),
(287, 'Abdallah', 'Mosaad Ahmed Mohamed', 19, '2', 'student287@hti.edu.eg', 'Qena', 15000.0, 'Artificial Intelligence', '01005849301'),
(288, 'Abdallah', 'Moataz Samir Mohamed Elmongy', 19, '2', 'student288@hti.edu.eg', 'Port Said', 15000.0, 'Artificial Intelligence', '01116950412'),
(289, 'Abdelrahman', 'Ahmed Oqab Ibrahim Oqab', 19, '2', 'student289@hti.edu.eg', 'Suez', 15000.0, 'Artificial Intelligence', '01227061523'),
(290, 'Abdelrahman', 'Ahmed Mohamed Eid Mohamed', 19, '2', 'student290@hti.edu.eg', 'Damietta', 15000.0, 'Artificial Intelligence', '01538172634'),
(291, 'Abdelrahman', 'Ahmed Mahmoud Mohamed Elnajjar', 19, '2', 'student291@hti.edu.eg', 'Damanhour', 15000.0, 'Artificial Intelligence', '01049283745'),
(292, 'Abdelrahman', 'Osama Mohamed Abdelhamid Abdallah', 19, '2', 'student292@hti.edu.eg', 'Banha', 15000.0, 'Artificial Intelligence', '01160394856'),
(293, 'Abdelrahman', 'Ismail Shebl Abdelaziz Shaheen', 19, '2', 'student293@hti.edu.eg', 'Shibin El Kom', 0.0, 'Artificial Intelligence', '01271405967'),
(294, 'Abdelrahman', 'Ismail Taha Ali', 19, '2', 'student294@hti.edu.eg', 'Kafr El Sheikh', 15000.0, 'Artificial Intelligence', '01582516078'),
(295, 'Abdelrahman', 'Ashraf Ahmed Mohamed Hassan', 19, '2', 'student295@hti.edu.eg', 'Cairo', 15000.0, 'Artificial Intelligence', '01093627189'),
(296, 'Abdelrahman', 'Ashraf Zakaria Hassan Shokry', 19, '2', 'student296@hti.edu.eg', 'Giza', 15000.0, 'Artificial Intelligence', '01104738290'),
(297, 'Abdelrahman', 'Elamir Mohamed Farghaly Ahmed', 19, '2', 'student297@hti.edu.eg', 'Alexandria', 15000.0, 'Artificial Intelligence', '01215849301'),
(298, 'Abdelrahman', 'Ayman Gamil Mohamed Hussein', 19, '2', 'student298@hti.edu.eg', 'Mansoura', 15000.0, 'Artificial Intelligence', '01526950412'),
(299, 'Abdelrahman', 'Tamer Abdelkarim Mokhtar', 19, '2', 'student299@hti.edu.eg', 'Tanta', 15000.0, 'Artificial Intelligence', '01037061523'),
(300, 'Abdelrahman', 'Hassan Mahmoud Gabry Mohamed', 19, '2', 'student300@hti.edu.eg', 'Zagazig', 15000.0, 'Artificial Intelligence', '01148172634');


insert into courses (num_st, cou_name,hours) 
values
(1, 'AI Basics', 85.5),
(2, 'Machine L', 90.0),
(3, 'Deep Learn', 95.5),
(4, 'Computer V', 88.0),
(5, 'NLP', 82.5),
(6, 'Robotics', 92.0),
(7, 'Cyber Sec', 86.0),
(8, 'Ethical H', 94.5),
(9, 'Network S', 89.0),
(10, 'Cryptogra', 91.5),
(11, 'Forensics', 83.0),
(12, 'Data Anal', 87.5),
(13, 'Big Data', 96.0),
(14, 'Statistic', 84.0),
(15, 'Data Vis', 81.5),
(16, 'SQL Mining', 93.0),
(17, 'Python DS', 89.5),
(18, 'Mechatroni', 97.0),
(19, 'Sensors', 85.0),
(20, 'Actuators', 82.0),
(21, 'Control S', 90.5),
(22, 'PLC Sys', 88.5),
(23, 'Dynamics', 94.0),
(24, 'Autotroni', 98.0),
(25, 'Car Elecs', 86.5),
(26, 'EV Tech', 91.0),
(27, 'Engine C', 83.5),
(28, 'Vehicle N', 87.0),
(29, 'Diagnosti', 95.0);

alter table employees
drop column Experence ;


INSERT INTO Employees (ID_em, fs_name, ls_name, age, level_em, Email, Address, salary, mge, dep_em) VALUES
-- 1. رؤساء الأقسام (mge = NULL)
(1, 'Mostafa', 'Wael Gomaa', 45, 'Head of Department', 'm.wael@hti.edu.eg', 'Cairo', 25000.0, NULL, 'Artificial Intelligence'),
(7, 'Mohamed', 'Essam Eldin', 46, 'Head of Department', 'mohamed.essam@hti.edu.eg', 'Ismailia', 26000.0, NULL, 'Cybersecurity'),
(12, 'Tariq', 'Gamal Taher', 44, 'Head of Department', 'tariq.gamal@hti.edu.eg', 'Beni Suef', 24000.0, NULL, 'Data Science'),
(18, 'Hazem', 'Hassan Mostafa', 48, 'Head of Department', 'hazem.hassan@hti.edu.eg', 'Damietta', 28000.0, NULL, 'Mechatronics'),
(24, 'Mina', 'Saad Fawzy', 45, 'Head of Department', 'mina.saad@hti.edu.eg', 'Giza', 25500.0, NULL, 'Autotronics'),

-- 2. بقية أعضاء هيئة التدريس والمعيدين
(2, 'Ahmed', 'Mohamed Ali', 38, 'Professor / Doctor', 'ahmed.mohamed@hti.edu.eg', 'Giza', 18000.0, 1, 'Artificial Intelligence'),
(3, 'Fatma', 'Hassan Ali', 34, 'Doctor', 'fatma.hassan@hti.edu.eg', 'Alexandria', 15000.0, 1, 'Artificial Intelligence'),
(4, 'Hoda', 'Gamal Eldin', 30, 'Assistant Doctor', 'hoda.gamal@hti.edu.eg', 'Mansoura', 12000.0, 1, 'Artificial Intelligence'),
(5, 'Ibrahim', 'Ramzy Atia', 24, 'Teaching Assistant (TA)', 'ibrahim.ramzy@hti.edu.eg', 'Tanta', 7000.0, 1, 'Artificial Intelligence'),
(6, 'Basmala', 'Ahmed Mohamed', 23, 'Teaching Assistant (TA)', 'basmala.ahmed@hti.edu.eg', 'Zagazig', 6500.0, 1, 'Artificial Intelligence'),

(8, 'Sherif', 'Mohamed Massoud', 40, 'Professor / Doctor', 'sherif.massoud@hti.edu.eg', 'Aswan', 19000.0, 7, 'Cybersecurity'),
(9, 'Karim', 'Nader Ramadan', 32, 'Doctor', 'karim.nader@hti.edu.eg', 'Luxor', 14000.0, 7, 'Cybersecurity'),
(10, 'Habiba', 'Tamer Ali', 26, 'Teaching Assistant (TA)', 'habiba.tamer@hti.edu.eg', 'Assiut', 7500.0, 7, 'Cybersecurity'),
(11, 'Noha', 'Said Mohamed', 24, 'Teaching Assistant (TA)', 'noha.said@hti.edu.eg', 'Fayoum', 6800.0, 7, 'Cybersecurity'),

(13, 'Seif', 'Eldin Mohamed', 37, 'Professor / Doctor', 'seif.mohamed@hti.edu.eg', 'Minia', 18500.0, 12, 'Data Science'),
(14, 'Mariam', 'Ashraf Raafat', 33, 'Doctor', 'mariam.ashraf@hti.edu.eg', 'Sohag', 15500.0, 12, 'Data Science'),
(15, 'Waleed', 'Ismail Mohamed', 29, 'Assistant Doctor', 'waleed.ismail@hti.edu.eg', 'Qena', 11000.0, 12, 'Data Science'),
(16, 'Omnia', 'Mahmoud Said', 25, 'Teaching Assistant (TA)', 'omnia.said@hti.edu.eg', 'Port Said', 7200.0, 12, 'Data Science'),
(17, 'Esraa', 'Bashir Mahmoud', 24, 'Teaching Assistant (TA)', 'esraa.bashir@hti.edu.eg', 'Suez', 7000.0, 12, 'Data Science'),

(19, 'Khaled', 'Tarek Mostafa', 41, 'Professor / Doctor', 'khaled.tarek@hti.edu.eg', 'Damanhour', 19500.0, 18, 'Mechatronics'),
(20, 'Amr', 'Khaled Elsayed', 35, 'Doctor', 'amr.khaled@hti.edu.eg', 'Banha', 16000.0, 18, 'Mechatronics'),
(21, 'Abdelrahman', 'Magdy Helmy', 31, 'Assistant Doctor', 'abdelrahman.magdy@hti.edu.eg', 'Shibin El Kom', 12500.0, 18, 'Mechatronics'),
(22, 'Fady', 'Magdy Ezekiel', 27, 'Teaching Assistant (TA)', 'fady.magdy@hti.edu.eg', 'Kafr El Sheikh', 7800.0, 18, 'Mechatronics'),
(23, 'Nada', 'Taha Abdelgelil', 24, 'Teaching Assistant (TA)', 'nada.taha@hti.edu.eg', 'Cairo', 7000.0, 18, 'Mechatronics'),

(25, 'Ziad', 'Ashraf Ahmed', 38, 'Professor / Doctor', 'ziad.ashraf@hti.edu.eg', 'Alexandria', 18000.0, 24, 'Autotronics'),
(26, 'Youssef', 'Ahmed Abdelshafy', 33, 'Doctor', 'youssef.ahmed@hti.edu.eg', 'Mansoura', 15000.0, 24, 'Autotronics'),
(27, 'Tamer', 'Khamis Hassan', 30, 'Assistant Doctor', 'tamer.khamis@hti.edu.eg', 'Tanta', 11500.0, 24, 'Autotronics'),
(28, 'Youssef', 'Adel Kamel', 26, 'Teaching Assistant (TA)', 'youssef.adel@hti.edu.eg', 'Zagazig', 7500.0, 24, 'Autotronics'),
(29, 'Yasmin', 'Essam Abdelmohsen', 24, 'Teaching Assistant (TA)', 'yasmin.essam@hti.edu.eg', 'Ismailia', 7000.0, 24, 'Autotronics'),

(30, 'Mahmoud', 'Ibrahim Hassan', 32, 'Doctor', 'mahmoud.ibrahim@hti.edu.eg', 'Aswan', 14500.0, 1, 'Artificial Intelligence'),
(31, 'Sara', 'Ahmed Mahmoud', 28, 'Assistant Doctor', 'sara.ahmed@hti.edu.eg', 'Luxor', 10500.0, 1, 'Artificial Intelligence'),
(32, 'Eslam', 'Sobhy Momen', 27, 'Teaching Assistant (TA)', 'eslam.sobhy@hti.edu.eg', 'Assiut', 7500.0, 1, 'Artificial Intelligence'),
(33, 'Jana', 'Mohamed Abdelkawy', 24, 'Teaching Assistant (TA)', 'jana.mohamed@hti.edu.eg', 'Fayoum', 7000.0, 1, 'Artificial Intelligence'),
(34, 'Nour', 'Eldin Mohamed', 34, 'Doctor', 'nour.eldin@hti.edu.eg', 'Beni Suef', 15000.0, 7, 'Cybersecurity'),
(35, 'Aya', 'Samir Mostafa', 28, 'Assistant Doctor', 'aya.samir@hti.edu.eg', 'Minia', 11000.0, 7, 'Cybersecurity'),
(36, 'Moaz', 'Sayed Attia', 26, 'Teaching Assistant (TA)', 'moaz.sayed@hti.edu.eg', 'Sohag', 7400.0, 7, 'Cybersecurity'),
(37, 'Radwa', 'Mohamed Ramadan', 26, 'Teaching Assistant (TA)', 'radwa.mohamed@hti.edu.eg', 'Qena', 7300.0, 12, 'Data Science'),
(38, 'Dina', 'Ragab Eissa', 25, 'Teaching Assistant (TA)', 'dina.ragab@hti.edu.eg', 'Port Said', 7100.0, 12, 'Data Science'),
(39, 'Hossam', 'Ahmed Mahmoud', 30, 'Assistant Doctor', 'hossam.ahmed@hti.edu.eg', 'Suez', 12000.0, 12, 'Data Science'),
(40, 'Rania', 'Kamal Hussein', 29, 'Assistant Doctor', 'rania.kamal@hti.edu.eg', 'Damietta', 11500.0, 18, 'Mechatronics'),
(41, 'Adham', 'Salem Shehata', 26, 'Teaching Assistant (TA)', 'adham.salem@hti.edu.eg', 'Damanhour', 7500.0, 18, 'Mechatronics'),
(42, 'Mennatullah', 'Hazzam Mohamed', 24, 'Teaching Assistant (TA)', 'mennatullah.hazzam@hti.edu.eg', 'Banha', 7000.0, 18, 'Mechatronics'),
(43, 'Mai', 'Mahmoud Abdullah', 24, 'Teaching Assistant (TA)', 'mai.mahmoud@hti.edu.eg', 'Shibin El Kom', 6900.0, 24, 'Autotronics'),
(44, 'Ghada', 'Mohamed Ibrahim', 26, 'Teaching Assistant (TA)', 'ghada.mohamed@hti.edu.eg', 'Kafr El Sheikh', 7400.0, 24, 'Autotronics'),
(45, 'Emad', 'Magdy Saber', 31, 'Assistant Doctor', 'emad.magdy@hti.edu.eg', 'Cairo', 12200.0, 24, 'Autotronics'),
(46, 'Riham', 'Ibrahim Ramadan', 27, 'Teaching Assistant (TA)', 'riham.ibrahim@hti.edu.eg', 'Giza', 7600.0, 1, 'Artificial Intelligence'),
(47, 'Sameh', 'Samir Ahmed', 28, 'Assistant Doctor', 'sameh.samir@hti.edu.eg', 'Alexandria', 10800.0, 7, 'Cybersecurity'),
(48, 'Salma', 'Ayman Obeid', 25, 'Teaching Assistant (TA)', 'salma.ayman@hti.edu.eg', 'Mansoura', 7200.0, 12, 'Data Science'),
(49, 'Bilal', 'Tamer Fouad', 27, 'Teaching Assistant (TA)', 'bilal.tamer@hti.edu.eg', 'Tanta', 7500.0, 18, 'Mechatronics'),
(50, 'Shahd', 'Ibrahim Ali', 24, 'Teaching Assistant (TA)', 'shahd.ibrahim@hti.edu.eg', 'Zagazig', 6800.0, 24, 'Autotronics');



TRUNCATE TABLE student_courses;

INSERT IGNORE INTO student_courses (student_id, course_id) 
VALUES 
(45, 12),
(112, 3),
(78, 25),
(190, 8),
(14, 19),
(156, 3),
(89, 1),
(23, 15),
(187, 22),
(65, 10),
(132, 27),
(4, 5),
(110, 18),
(92, 14),
(175, 29),
(37, 7),
(143, 21),
(58, 11),
(198, 4),
(81, 26),
(19, 16),
(124, 9),
(50, 24),
(165, 2),
(102, 13),
(31, 20),
(170, 6),
(86, 28),
(12, 17),
(149, 23),
(73, 3),
(180, 15),
(25, 22),
(115, 8),
(60, 20),
(138, 12),
(9, 19),
(152, 1),
(41, 27),
(161, 10),
(95, 5),
(120, 26),
(18, 14),
(177, 21),
(55, 9),
(105, 18),
(83, 4),
(140, 25),
(28, 11),
(192, 7);

-- diplay count about student

select count(*) as count_of_stu 
from students ;

-- display how is not pay the money

select ID_st,FS_name,LS_name,Grade,money,dep_st 
from students
where money = 0 ;

-- diplay how from student take courese in collage

select s.ID_st, s.FS_name, s.LS_name, c.cou_name
from students AS s
join courses AS c
  ON c.num_st = s.ID_st;

-- count employee in department

select dep_em , count(*) 
from employees
group by dep_em ;

-- diplay how from building available rooms

select building,count(*)
from rooms 
group by building 
order by building asc ;

-- information about department

select dep_em , level_em ,count(level_em ) as count_employee
from employees
group by dep_em ,level_em
order by count_employee desc;

-- show all courses

select * 
from courses ;