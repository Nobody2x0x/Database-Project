create database interfaculty_competition_registration;
use interfaculty_competition_registration;

create table student(
	email_addr varchar(255) not null unique,
	student_id varchar(50) primary key, -- Add check for prefix
    department varchar(100) not null,
    name varchar(100) not null
) ENGINE = InnoDB;

create table venue(
	venue_id varchar(50) primary key, -- Add check for prefix
    seating_cap int not null check (seating_cap > 0),
    venue_name varchar(200) not null
) ENGINE = InnoDB;

create table organizer(
	phone_num varchar(20) not null unique,
	organizer_id varchar(50) primary key, -- Add check for prefix
    organizer_name varchar(200) not null
) ENGINE = InnoDB;

create table event(
	event_id varchar(50) primary key, -- Add check for prefix
    organizer_id varchar(50) not null, -- Add check for prefix
    venue_id varchar(50) not null, -- Add check for prefix
    constraint fk_event_organizer foreign key (organizer_id) references organizer(organizer_id),
    constraint fk_event_venue foreign key (venue_id) references venue(venue_id),
    max_register_cap int not null check (max_register_cap > 0),
    start_time timestamp not null,
    event_division varchar(20) not null check (event_division in ('novice', 'open', 'advanced')),
    title varchar(200) not null
) ENGINE = InnoDB;

create table registration(
	student_id varchar(50) not null, -- Add check for prefix
    event_id varchar(50) not null, -- Add check for prefix
    reg_timestamp timestamp default current_timestamp not null,
    reg_status varchar(20) not null check (reg_status in ('registered', 'cancelled')),    
    primary key (student_id, event_id),
    constraint fk_registration_student foreign key (student_id) references student(student_id),
    constraint fk_registration_event foreign key (event_id) references event(event_id)
) ENGINE = InnoDB;
