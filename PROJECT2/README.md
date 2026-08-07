# UG Department of Computer Engineering Management System (CPEN 208 Project 1 and 2)

An API and web service application built with **Next.js 14** and **PostgreSQL** that provides role-based dashboards for Students, Lecturers, Teaching Assistants (TAs), and Heads of Department (HODs).

### Prerequisites Before getting started, make sure you have the following installed on your machine:

- **Node.js** (v14.x or higher)
- **PostgreSQL** (v14 or higher)
- **pgAdmin**
- **VS code or any IDE**

## Getting Started

If you're reading this it means you're alread in the github repo so,

1. Download a zip of this project and extract it. Open the _app_ folder in you VScode
2. To Install all required Node.js packages in you terminal. Type:
   `npm install`
3. Now, you need to restore the PostgreSQL database using the provided backup script.

### Database Setup Instructions

To get the database up and running on your machine, follow these steps:

1. Create a Blank Database
   • Open pgAdmin (or your preferred PostgreSQL client).
   • Create a new database named _cpen_db_.
2. Right-click your newly created database
   (_cpen_db_) and select Query Tool.
3. Click the Open File icon and select the _cpen_db_backup.sql_ file from the database folder.
4. Click the Execute/Run button (or press F5).

_All tables, constraints, and sample data will be automatically generated_

### Environment Setup

1. Go back to VS code and create a _.env.local_ file in the root directory of the project:
2. Add your PostgreSQL connection details to _.env.local_ Type into the file:
   `DATABASE_URL=postgres://postgres:YOUR_PASSWORD@localhost:5432/cpen208_db`

_(Replace YOUR_PASSWORD with your actual local PostgreSQL password)._

### Running the Application

- Start the local development server by tying into your terminal:
  `npm run dev`
- Open http://localhost:3000 in your browser to view the application!
  Testing the Dashboards
- You can test the different role-based views using the following sample database users that have been preregistered (you cannot create an account for an unregistered user):

#### Registered roles for testing

##### STUDENTS

- EMAIL: esarpongosei@st.ug.edu.gh
- PASSWORD: 12345
  <BR><BR>
- EMAIL: snsackey@st.ug.edu.gh'
- PASSWORD: 67890
  <BR><BR>
- EMAIL: cbaffour@st.ug.edu.gh
- PASSWORD: 54321

##### TAEACHINS ASSISTANTs

- EMAIL: akosua.addo91@ug.edu.gh
- PASSWORD:3333
  <BR><BR>
- EMAIL: kwame.oppong19@ug.edu.gh
- PASSWORD: 4444

##### HEAD OF DEPARTMENT

- EMAIL: rasowah@ug.edu.gh
- PASSWORD: hod1

##### LECTURERS

- EMAIL: gmills@ug.edu.gh
- PASSWORD:2222
