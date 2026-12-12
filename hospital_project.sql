create database Hospital_management_system;
use Hospital_management_system;

select * from hospital_departments;
select * from hospital_doctors;
select * from hospital_patients;
select * from hospital_appointments;
select * from hospital_treatments;
select * from hospital_patient_treatments;
select * from hospital_billing;

-- Project Task
 
-- Task 1 : Display all patient records;
select * from hospital_patients;

-- Task 2: show all doctors along with their experience
select doctor_name,experience_years from hospital_doctors;

-- Task 3: List all departments available in the hospital
select department_name from  hospital_departments;

-- Task 4: Display all appointments which are scheduled
select * from hospital_appointments
where status = "scheduled";

-- Task 5: show all male patients whose age is above 40
select * from hospital_patients
where gender = "male" and age > 40;

-- Task 6: Display treatments where cost is greater than 10,000
select * from hospital_treatments
where cost > 10000;

-- Task 7: show doctors working in the cardiology department
select d.doctor_name 
from hospital_doctors d 
join hospital_departments dep 
on d.department_id = dep.department_id
where dep.department_name ="cardiology";

-- Task 8: display appointments that are cancelled
select * from hospital_appointments
where status = "cancelled";

-- Task 9 : Display patient name along with their appointment date
select hp.patient_name,ha.appointment_date
from hospital_patients hp 
join hospital_appointments ha 
on hp.patient_id = ha.patient_id;

-- Task 10 : Show doctor name along with their department name
select d.doctor_name,dep.department_name
from hospital_doctors d 
join hospital_departments dep 
on d.department_id = dep.department_id;

-- Task 11 : Display patient name and doctor name for each appointment
select hp.patient_name,d.doctor_name,ha.appointment_date
from hospital_patients hp 
join hospital_appointments ha on hp.patient_id = ha.patient_id
join  hospital_doctors d on ha.doctor_id = d.doctor_id ;

-- Task 12 : show treatment details performed during each appointment
select ha.appointment_id,hpt.patient_treatment_id,t.treatment_id 
from hospital_appointments ha 
join hospital_patient_treatments hpt on ha.appointment_id = hpt.appointment_id
join hospital_treatments t on hpt.treatment_id = t.treatment_id ;

-- Task 13 : count total number of appointments for each doctor
select d.doctor_name,count(*) as total_appointment
from  hospital_doctors d 
join hospital_appointments ha on ha.doctor_id = d.doctor_id 
group by d.doctor_name;

-- Task 14: Find total number of patients for each city
select city, count(*) as total_patients
from hospital_patients
group by city ;
 
-- Task 15 : Display total number of treatments performed
select count(*) as total_treatment
from hospital_patient_treatments;

-- Task 16 : Find the total billing amount generated from paid payments
select sum(bill_id) as total_billing_amount
from hospital_treatments t 
join hospital_patient_treatments hpt on t.treatment_id = hpt.treatment_id
join hospital_billing hb on hpt.patient_treatment_id = hb.patient_treatment_id
where payment_status = "paid";

-- Task 17 : Display number of appointments handled by each department
select dep.department_name,count(*) as total_appointment
from hospital_departments dep 
join hospital_doctors d on dep.department_id = d.department_id
join hospital_appointments ha on d.doctor_id = ha.doctor_id
group by dep.department_name;

-- Task 18: Display all doctors whose experience in between 5 and 15 years
select * from hospital_doctors
where experience_years between "5" and "15";

-- Task 19: Find top 5 doctors who handled maximum appointments
 select d.doctor_name,count(ha.appointment_id) as total_appointments
 from hospital_doctors d 
 join hospital_appointments ha 
 on d.doctor_id = ha.doctor_id
 group by d.doctor_name
 order by total_appointments desc
 limit 5;
 
 -- Task 20 : Display department generating highest revenue
 select dep.department_name,sum(t.cost) as total_revenue
 from hospital_departments dep 
 join hospital_doctors d  on dep.department_id = d.department_id
 join hospital_appointments ha on d.doctor_id = ha.doctor_id
 join hospital_patient_treatments hpt on ha.appointment_id = hpt.appointment_id
 join hospital_treatments t on hpt.treatment_id = t.treatment_id
 group by dep.department_name
 order by  total_revenue desc
 limit 1;
 
 -- Task 21: Show complete treatment history for each patient
 select hp.patient_id,hp.patient_name,ha.appointment_date,ha.appointment_id,
 t.treatment_id,t.treatment_name,t.cost
 from hospital_patients hp 
 join hospital_appointments ha on hp.patient_id = ha.patient_id
 join  hospital_patient_treatments hpt on ha.appointment_id = hpt.appointment_id
 join hospital_treatments t on hpt.treatment_id = t.treatment_id
 order by hp.patient_id,ha.appointment_date;
 
 -- Task 22 : Find patient who spent highest amount on treatments.
 select hp.patient_id,hp.patient_name,sum(t.cost) as highest_amount
 from hospital_patients hp 
 join hospital_appointments ha on hp.patient_id = ha.patient_id
 join  hospital_patient_treatments hpt on ha.appointment_id = hpt.appointment_id
 join hospital_treatments t on hpt.treatment_id = t.treatment_id
 group by hp.patient_id,hp.patient_name
 order by highest_amount desc
 limit 1;
 
-- Task 23:  Find most frequently used payment method.
select payment_method, count(*) AS total_usage
from  hospital_billing
group by payment_method
order by total_usage desc
limit 1;

 -- Task 24 : Display doctor ranking based on total appointments handled.
 select doctor_name,total_appointments,
 dense_rank() over(order by total_appointments desc) as ranking
 from
 (select d.doctor_id,d.doctor_name,count(ha.appointment_id) as total_appointments
 from hospital_doctors d 
 join hospital_appointments ha on d.doctor_id = ha.doctor_id 
 group by d.doctor_id,d.doctor_name) as doctor_status
 order by ranking;
 
 -- Task 25: Find month-wise appointment count
 select month(appointment_date) as month,count(*) total_appointments
 from hospital_appointments
 group by month(appointment_date)
 order by total_appointments;
 
 -- Task 26 : Find doctors who never received any appointment.
 select d.doctor_id,d.doctor_name
 from  hospital_doctors d 
 left join hospital_appointments ha on d.doctor_id = ha.doctor_id 
 where ha.doctor_id is null;
 
-- Task 27 : Display patients who visited more than 3 times.
select hp.patient_id, hp.patient_name ,count(*) as total_visits
from hospital_patients hp 
join hospital_appointments ha 
on hp.patient_id = ha.patient_id 
where ha.status="completed"
group by hp.patient_name,hp.patient_id
having total_visits>3;

-- Task 28 :Identify peak appointment day of the week.
select dayofweek(appointment_date),dayname(appointment_date),count(*) as total_appointments
from hospital_appointments 
group by dayofweek(appointment_date),dayname(appointment_date)
order by total_appointments desc
limit 1;

-- Task 29 : Find treatment popularity ranking.
select treatment_name,treatment_count,
dense_rank() over( order by treatment_count desc) as ranking
from 
(select t.treatment_name,count(*) as treatment_count
from hospital_treatments t 
join  hospital_patient_treatments hpt 
on t.treatment_id = hpt.treatment_id
group by  t.treatment_name ) as popular_treatment
order by treatment_count desc;

-- Task 30 : Identify doctors generating highest treatment revenue
select d.doctor_name,sum(t.cost) as total_revenue
from hospital_doctors d
join hospital_appointments ha on d.doctor_id = ha.doctor_id 
join hospital_patient_treatments hpt on ha.appointment_id = hpt.appointment_id
join hospital_treatments t on hpt.treatment_id = t.treatment_id
group by d.doctor_name
order by total_revenue desc
limit 1;

-- Task 31: Find average billing amount per patient
select hp.patient_id,hp.patient_name,avg(t.cost) as avg_amount
from hospital_patients hp 
join hospital_appointments ha on hp.patient_id = ha.patient_id
join hospital_patient_treatments hpt on ha.appointment_id = hpt.appointment_id 
join hospital_treatments t on hpt.treatment_id = t.treatment_id 
join hospital_billing hb on hpt.patient_treatment_id = hb.patient_treatment_id
group by hp.patient_id,hp.patient_name
order by avg_amount desc;

-- Task 32 :  Show payment status distribution.
select payment_status ,count(*) total_count
from hospital_billing 
group by payment_status;

-- Task 33 : Find average treatment cost.
select t.treatment_id, t.treatment_name,avg(t.cost) as treatment_cost
from hospital_treatments t 
join  hospital_patient_treatments hpt 
on t.treatment_id = hpt.treatment_id
group by  t.treatment_id, t.treatment_name
order by treatment_cost desc;

-- Task 34 : Create a report showing :
• Patient Name
• Doctor Name
• Department
• Treatment
• Billing Status 

select hp.patient_name,d.doctor_name,dep.department_name,t.treatment_name,hb.payment_status
from  hospital_doctors d
join hospital_appointments ha on d.doctor_id = ha.doctor_id 
join hospital_patients hp on hp.patient_id = ha.patient_id
join hospital_patient_treatments hpt on ha.appointment_id = hpt.appointment_id
join hospital_treatments t on  t.treatment_id = hpt.treatment_id
join hospital_billing hb on hpt.patient_treatment_id = hb.patient_treatment_id
join hospital_departments dep on d.department_id = dep.department_id;

-- Task 35 : Create procedure to display appointment history of a patient.
delimiter //
create procedure appointment_history(in p_patient_id int )
begin 
     select appointment_id,appointment_date,status
     from hospital_appointments 
     where patient_id = p_patient_id;
end//

delimiter ;

call appointment_history(36);



 