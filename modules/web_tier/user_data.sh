#!/bin/bash

apt-get update -y
apt-get install -y nginx

cat <<EOF > /etc/nginx/sites-available/default
server {

```
listen 80;

location / {

    root /var/www/html;
    index index.html;
    try_files \$uri \$uri/ =404;
}

location /employee {
    proxy_pass http://${internal_alb_dns_name};
}

location /employees {
    proxy_pass http://${internal_alb_dns_name};
}

location /health {
    proxy_pass http://${internal_alb_dns_name};
}
```

}
EOF

cat <<EOF > /var/www/html/index.html

<!DOCTYPE html>

<html>
<head>
    <title>Employee Registration Portal</title>
</head>
<body>

<h1>Employee Registration Portal</h1>

<form id="employeeForm">

```
<label>Name</label><br>
<input type="text" id="name"><br><br>

<label>Email</label><br>
<input type="email" id="email"><br><br>

<button type="submit">
    Register
</button>
```

</form>

<h2>Employees</h2>

<ul id="employees"></ul>

<script>

document.getElementById("employeeForm")
.addEventListener("submit", async function(e){

    e.preventDefault();

    const name =
      document.getElementById("name").value;

    const email =
      document.getElementById("email").value;

    await fetch("/employee", {

        method: "POST",

        headers: {
            "Content-Type": "application/json"
        },

        body: JSON.stringify({
            name,
            email
        })

    });

    loadEmployees();
});

async function loadEmployees() {

    const response =
      await fetch("/employees");

    const employees =
      await response.json();

    const list =
      document.getElementById("employees");

    list.innerHTML = "";

    employees.forEach(emp => {

        const li =
          document.createElement("li");

        li.textContent =
          emp.name + " - " + emp.email;

        list.appendChild(li);

    });
}

loadEmployees();

</script>

</body>
</html>
EOF

systemctl enable nginx
systemctl restart nginx
