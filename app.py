from flask import Flask, render_template, request

app = Flask(__name__)

# ---------------- STUDENTS ----------------

students_data = [
    (101, "Roshini", "CSE", 8.5),
    (102, "Ananya", "CSE", 7.8),
    (103, "Rahul", "ISE", 8.1),
    (104, "Kiran", "ECE", 6.9),
    (105, "Sneha", "CSE", 9.0)
]

# ---------------- COMPANIES ----------------

companies_data = [
    (1, "Infosys", "5.5", "Bangalore"),
    (2, "TCS", "4.5", "Hyderabad"),
    (3, "Wipro", "4.2", "Chennai"),
    (4, "Accenture", "6.0", "Bangalore"),
    (5, "Capgemini", "5.0", "Pune")
]

# ---------------- PLACEMENTS ----------------

placements_data = [
    (201, "Infosys", "7.0", "Python"),
    (202, "TCS", "6.5", "Java"),
    (203, "Wipro", "7.5", "SQL"),
    (204, "Accenture", "8.0", "Data Analytics"),
    (205, "Capgemini", "6.8", "Web Development")
]

# ---------------- APPLICATIONS ----------------

applications_data = [
    (1, "Roshini", "Infosys", "Eligible"),
    (2, "Ananya", "TCS", "Eligible"),
    (3, "Rahul", "Wipro", "Eligible"),
    (4, "Kiran", "Accenture", "Rejected"),
    (5, "Sneha", "Capgemini", "Eligible")
]

# ---------------- HOME ----------------

@app.route('/')
def home():
    return render_template("home.html")

# ---------------- STUDENTS ----------------

@app.route('/students', methods=['GET', 'POST'])
def students():

    global students_data

    if request.method == 'POST':

        if 'delete_id' in request.form:

            delete_id = request.form['delete_id']

            students_data = [
                s for s in students_data
                if str(s[0]) != delete_id
            ]

        else:

            sid = request.form['id']
            name = request.form['name']
            dept = request.form['dept']
            cgpa = request.form['cgpa']

            students_data.append(
                (sid, name, dept, cgpa)
            )

    return render_template(
        "students.html",
        students=students_data
    )

# ---------------- COMPANIES ----------------

@app.route('/companies', methods=['GET', 'POST'])
def companies():

    global companies_data

    if request.method == 'POST':

        if 'delete_id' in request.form:

            delete_id = request.form['delete_id']

            companies_data = [
                c for c in companies_data
                if str(c[0]) != delete_id
            ]

        else:

            cid = request.form['cid']
            cname = request.form['cname']
            package = request.form['package']
            location = request.form['location']

            companies_data.append(
                (cid, cname, package, location)
            )

    return render_template(
        "companies.html",
        companies=companies_data
    )

# ---------------- PLACEMENTS ----------------

@app.route('/placements', methods=['GET', 'POST'])
def placements():

    global placements_data

    if request.method == 'POST':

        if 'delete_id' in request.form:

            delete_id = request.form['delete_id']

            placements_data = [
                p for p in placements_data
                if str(p[0]) != delete_id
            ]

        else:

            pid = request.form['pid']
            company = request.form['company']
            cgpa = request.form['cgpa']
            skill = request.form['skill']

            placements_data.append(
                (pid, company, cgpa, skill)
            )

    return render_template(
        "placements.html",
        placements=placements_data
    )

# ---------------- APPLICATIONS ----------------

@app.route('/applications', methods=['GET', 'POST'])
def applications():

    global applications_data

    if request.method == 'POST':

        if 'delete_id' in request.form:

            delete_id = request.form['delete_id']

            applications_data = [
                a for a in applications_data
                if str(a[0]) != delete_id
            ]

        else:

            aid = request.form['aid']
            student = request.form['student']
            company = request.form['company']
            status = request.form['status']

            applications_data.append(
                (aid, student, company, status)
            )

    return render_template(
        "applications.html",
        applications=applications_data
    )

# ---------------- RUN ----------------

if __name__ == "__main__":
    app.run(debug=True)