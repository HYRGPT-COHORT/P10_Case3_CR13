<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%
  String ctx = request.getContextPath();

  String base = "/auth";

%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Flight Reservation - Login</title>
  <style>
    :root{
      --bg:#f6f7fb; --card:#ffffff; --text:#0f172a; --muted:#64748b;
      --nav:#111827; --border:#e5e7eb; --primary:#5b5bd6; --primary2:#4b4bc2;
      --shadow:0 10px 24px rgba(15, 23, 42, .08);
      --radius:14px;
      --danger:#b91c1c; --ok:#166534; --dangerBg:#fef2f2; --okBg:#f0fdf4;
    }
    *{box-sizing:border-box}
    body{margin:0; font-family:system-ui,-apple-system,Segoe UI,Roboto,Arial,sans-serif; background:var(--bg); color:var(--text);}
    a{color:inherit; text-decoration:none}
    .nav{
      height:58px; background:var(--nav); color:#fff; display:flex; align-items:center;
      justify-content:space-between; padding:0 18px;
    }
    .brand{display:flex; gap:10px; align-items:center; font-weight:700}
    .brand .logo{
      width:28px; height:28px; border-radius:8px; background:rgba(255,255,255,.14);
      display:grid; place-items:center;
    }
    .nav-links{display:flex; gap:14px; align-items:center; color:rgba(255,255,255,.86); font-weight:600; font-size:14px}
    .nav-links a{padding:8px 10px; border-radius:10px}
    .nav-links a:hover{background:rgba(255,255,255,.10)}
    .wrap{max-width:520px; margin:26px auto; padding:0 16px;}
    .card{
      background:var(--card); border:1px solid var(--border); border-radius:var(--radius);
      box-shadow:var(--shadow); padding:18px;
    }
    h1{font-size:18px; margin:0 0 6px}
    p{margin:0 0 14px; color:var(--muted); font-size:13px}
    .field{margin:10px 0}
    .field label{display:block; font-size:12px; color:var(--muted); margin:0 0 6px}
    .field input{
      width:100%; padding:11px 12px; border-radius:12px; border:1px solid var(--border);
      outline:none; font-size:14px; background:#fff;
    }
    .field input:focus{border-color:rgba(91,91,214,.45); box-shadow:0 0 0 4px rgba(91,91,214,.12)}
    .btn{
      width:100%; padding:10px 12px; border-radius:12px; border:1px solid transparent;
      font-weight:800; font-size:14px; cursor:pointer;
    }
    .btn-primary{background:var(--primary); color:#fff;}
    .btn-primary:hover{background:var(--primary2)}
    .row{display:flex; justify-content:space-between; gap:10px; align-items:center; margin-top:12px}
    .small{font-size:13px; color:var(--muted)}
    .alert{
      margin:10px 0 0; padding:10px 12px; border-radius:12px; border:1px solid var(--border);
      font-size:13px;
    }
    .alert:empty{display:none}
    .alert.error{border-color:#fecaca; background:var(--dangerBg); color:var(--danger)}
    .alert.ok{border-color:#bbf7d0; background:var(--okBg); color:var(--ok)}
    #formError{display:none;}
  </style>
</head>
<body>
  <header class="nav">
    <div class="brand">
      <div class="logo">✈</div>
      <div>Flight Reservation</div>
    </div>
    <nav class="nav-links">
      <a href="<%= ctx %>/">Home</a>
      <a href="<%= ctx %>/search-flights">Search Flights</a>
      <a href="<%= ctx %><%= base %>/login">Login</a>
      <a href="<%= ctx %><%= base %>/signup">Sign Up</a>
    </nav>
  </header>

  <main class="wrap">
    <section class="card">
      <h1>Login</h1>
      <p>Login to book flights and view your bookings.</p>

      <div class="alert error">${error}</div>
      <div class="alert ok">${success}</div>
      <div id="formError" class="alert error"></div>

      <form id="loginForm" action="<%= ctx %><%= base %>/login" method="post" autocomplete="off">
        <div class="field">
          <label for="email">Email</label>
          <input id="email" name="email" type="email" placeholder="name@example.com" required />
        </div>

        <div class="field">
          <label for="password">Password</label>
          <input id="password" name="password" type="password" placeholder="Enter password" minlength="6" required />
        </div>

        <button id="loginBtn" class="btn btn-primary" type="submit">Login</button>

        <div class="row">
          <span class="small">Don’t have an account?</span>
          <a class="small" href="<%= ctx %><%= base %>/signup"><strong>Sign Up</strong></a>
        </div>
      </form>
    </section>
  </main>

<%--   <script src="${pageContext.request.contextPath}/resources/js/login.js"></script> --%>
</body>
</html>
