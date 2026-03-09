<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
  String ctx = request.getContextPath();
  Object currentUser = session.getAttribute("CURRENT_USER"); // set by AuthController on login
  String email = "";
  try {
    if (currentUser != null) email = String.valueOf(currentUser.getClass().getMethod("getEmail").invoke(currentUser));
  } catch(Exception ignored) {}
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Flight Reservation - User Dashboard</title>
  <style>
    :root{
      --bg:#f6f7fb; --card:#fff; --text:#0f172a; --muted:#64748b; --nav:#111827;
      --border:#e5e7eb; --primary:#5b5bd6; --primary2:#4b4bc2; --shadow:0 10px 24px rgba(15,23,42,.08);
      --radius:14px;
    }
    *{box-sizing:border-box}
    body{margin:0; font-family:system-ui,-apple-system,Segoe UI,Roboto,Arial,sans-serif; background:var(--bg); color:var(--text);}
    a{color:inherit; text-decoration:none}
    .nav{height:58px; background:var(--nav); color:#fff; display:flex; align-items:center; justify-content:space-between; padding:0 18px;}
    .brand{display:flex; gap:10px; align-items:center; font-weight:700}
    .brand .logo{width:28px; height:28px; border-radius:8px; background:rgba(255,255,255,.14); display:grid; place-items:center;}
    .nav-links{display:flex; gap:14px; align-items:center; color:rgba(255,255,255,.86); font-weight:600; font-size:14px}
    .nav-links a{padding:8px 10px; border-radius:10px}
    .nav-links a:hover{background:rgba(255,255,255,.10)}
    .wrap{max-width:1040px; margin:26px auto; padding:0 16px;}
    .card{background:var(--card); border:1px solid var(--border); border-radius:var(--radius); box-shadow:var(--shadow); padding:16px;}
    h1{font-size:18px; margin:0 0 6px}
    p{margin:0 0 14px; color:var(--muted); font-size:13px}
    .grid{display:grid; grid-template-columns: 1fr 1fr 1fr; gap:14px;}
    @media (max-width: 920px){ .grid{grid-template-columns: 1fr;} }
    .tile{padding:16px; border:1px solid var(--border); border-radius:14px; background:#fff;}
    .tile h3{margin:0 0 6px; font-size:15px}
    .tile p{margin:0 0 12px; color:var(--muted); font-size:13px}
    .btn{display:inline-flex; align-items:center; justify-content:center; padding:9px 12px; border-radius:12px; border:1px solid transparent; font-weight:800; font-size:14px; cursor:pointer;}
    .btn-primary{background:var(--primary); color:#fff;}
    .btn-primary:hover{background:var(--primary2)}
    .btn-ghost{background:#fff; border-color:var(--border); color:var(--text);}
    .btn-ghost:hover{background:#f8fafc}
    .pill{display:inline-block; font-size:12px; color:#334155; background:#f8fafc; border:1px solid var(--border); padding:7px 10px; border-radius:999px;}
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
      <a href="<%= ctx %>/user/dashboard">Dashboard</a>
      <a href="<%= ctx %>/user/my-bookings">My Bookings</a>
      <a href="${pageContext.request.contextPath}/auth/logout">Logout</a>
    </nav>
  </header>

  <main class="wrap">
    <section class="card">
      <h1>User Dashboard</h1>
      <p>Manage your bookings and search flights quickly.</p>
      <div class="pill">Logged in as: <strong><%= (email == null || email.isBlank()) ? "User" : email %></strong></div>
    </section>

    <div style="height:14px;"></div>

    <section class="grid">
      <div class="tile">
        <h3>Search Flights</h3>
        <p>Find flights by route and date.</p>
        <a class="btn btn-primary" href="<%= ctx %>/search-flights">Search</a>
      </div>

      <div class="tile">
        <h3>My Bookings</h3>
        <p>View confirmed bookings and tickets.</p>
        <a class="btn btn-primary" href="<%= ctx %>/user/my-bookings">Open</a>
      </div>

      <div class="tile">
        <h3>Help</h3>
        <p>Need to book? Search → Book → Add Passengers → Confirm.</p>
        <a class="btn btn-ghost" href="<%= ctx %>/search-flights">Start Booking</a>
      </div>
    </section>
  </main>
</body>
</html>
