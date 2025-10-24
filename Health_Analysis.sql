
create DATABASE healthcare;
use healthcare;

-- CREATING TABLES FOR HEALTHCARE ANALYSIS

-- Table for Diagnoses

create table Diagnoses(
DiagnosisID int primary key,
DiagnosisName varchar(255)
);

-- Table for Outcomes

create table Outcomes(
OutcomesID int primary key,
OutcomeName Varchar(255)
);

-- Table for Patients


create table Patients(
PatientsID int primary key,
Name varchar(255),
Age int,
Gender char(1),
DiagnosisID int,
AddmissionDate Date,
DischargeDate Date,
OutcomesID int,
TreatmentCost Decimal(10,2),
foreign key (DiagnosisID) references Diagnoses(DiagnosisID),
foreign key (OutcomesID) references Outcomes(OutcomesID),
);


-- Table for Labs


create table Labs(
LabID int primary key,
PatientsID int,
TestName Varchar(255),
Result Decimal(10,2),
NormalRange Varchar(255),
foreign key (PatientsID) references Patients(PatientsID),
);




-- retrive Detailed patients lab History;

select p.PatientsID,p.Name,d.DiagnosisName,o.OutcomeName,l.TestName,l.Result,l.NormalRange
from Patients p
join Diagnoses d on p.DiagnosisID = d.DiagnosisID
join Outcomes o on p.OutcomesID = o.OutcomesID
join Labs l on p.PatientsID = l.PatientsID
order by p.PatientsID,l.TestName;

-- Average Lab Results by Diagnoses;

select d.DiagnosisName,l.TestName,avg(l.Result) as AvgResults 
from Patients p
join Diagnoses d on p.DiagnosisID = d.DiagnosisID
join Labs l on p.PatientsID = l.PatientsID
group by d.DiagnosisName ,l.TestName;

-- count Abnormal Lab Results

select p.patientsID, p.Name , count(*) as abnormalrange
from Patients p
join Labs l on p.PatientsID = l.PatientsID
where (l.TestName = 'Hemoglobin' and l.Result > 1.2) or
(l.TestName = 'Blood Pressure' and l.Result > 200) or
(l.TestName = 'lood Sugar' and l.Result > 200) or
(l.TestName = 'Cholestero' and l.Result > 17)
group by p.patientsID,p.name
order by abnormalrange;

-- Diagnoses with treatment cost;

select d.DiagnosisName, sum(TreatmentCost) as Totalcost
from patients p
join Diagnoses d on p.DiagnosisID = d.DiagnosisID
group by d.DiagnosisName
order by Totalcost Desc;

-- Patients risk by age and gender

select p.name, p.age, p.gender, o.outcomeName, d.DiagnosisName
from patients p
join Diagnoses d on p.DiagnosisID = d.DiagnosisID
join Outcomes o on p.OutcomesID = o.OutcomesID
where age > 40 and OutcomeName != 'Recovered';