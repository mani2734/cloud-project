#!/bin/bash
set -euxo pipefail

dnf update -y
dnf install -y nginx

cat > /usr/share/nginx/html/index.html <<'EOF'
<!DOCTYPE html>
<html lang="de">
<head>
  <meta charset="UTF-8">
  <title>AlpinePulse Cloud Project</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      background: #f4f7f5;
      color: #1d352a;
      display: flex;
      align-items: center;
      justify-content: center;
      height: 100vh;
      margin: 0;
    }

    .card {
      background: white;
      padding: 48px;
      border-radius: 16px;
      box-shadow: 0 4px 18px rgba(0, 0, 0, 0.08);
      text-align: center;
      max-width: 560px;
    }

    h1 {
      margin-top: 0;
      color: #245a42;
    }

    p {
      line-height: 1.5;
    }
  </style>
</head>
<body>
  <main class="card">
    <h1>Hello World!</h1>
    <p>Die AlpinePulse-Webseite wird erfolgreich über eine skalierbare AWS-Infrastruktur bereitgestellt.</p>
  </main>
</body>
</html>
EOF

systemctl enable nginx
systemctl start nginx