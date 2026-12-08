# Demonstration credentials

Local academic testing only. These accounts exist only after the corresponding demo imports succeed. All listed demo accounts use password **DemoClinic@123**. Your existing administrator password is unchanged.

| Role | Login identifier | Name / context |
|---|---|---|
| Administrator | demo_admin | V5 demo administrator |
| Receptionist | demo_reception | V5 demo receptionist |
| Receptionist | demo_v6_reception | Additional V6 demo receptionist |
| Pharmacist | demo_pharmacy | V5 demo pharmacist |
| Pharmacist | demo_v6_pharmacy | Additional V6 demo pharmacist |
| Doctor | demo_dr_arif | Dr. Arif Hasan (Demo) |
| Doctor | demo_dr_nusrat | Dr. Nusrat Jahan (Demo) |
| Doctor | demo_dr_farhan | Dr. Farhan Ahmed (Demo) |
| Doctor | demo_dr_sadia | Dr. Sadia Rahman (Demo) |
| Doctor | demo_dr_tanvir | Dr. Tanvir Islam (Demo) |
| Doctor | demo_dr_maliha | Dr. Maliha Chowdhury (Demo) |
| Inactive receptionist | demo_inactive | Login should be rejected |

Staff login: `http://localhost/Clinic_Pharmacy_Management_System/modules/auth/login.php`. Use username, not email. Staff demo emails are `<username>@example.test`.

Patient login: `http://localhost/Clinic_Pharmacy_Management_System/modules/v6/index.php?page=login`. Use email (not username). Ten linked demo accounts are targeted: `demo.patient01@example.test` through `demo.patient10@example.test`. The V6 seed links matching fictional V5 records only and will skip already-linked accounts. Patient 01 is the intended prescription/order example; consult actual seeded records after import.

11 distinct bcrypt hashes (10 original demo staff hashes and one shared new demo hash) verified with PHP password_verify(). Login against a live database was not executed. Additional V6 staff accounts require the original demo pharmacist and V6 seed gate to pass.
