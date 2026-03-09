<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
 <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
 <%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
 
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Flight Reservation</title>
  <style>
    :root{
      --bg:#f6f7fb; --card:#ffffff; --text:#0f172a; --muted:#64748b;
      --nav:#111827; --border:#e5e7eb; --primary:#5b5bd6; --primary2:#4b4bc2;
      --shadow:0 10px 24px rgba(15, 23, 42, .08); --radius:14px;
    }
    *{box-sizing:border-box}
    body{margin:0; font-family:system-ui,-apple-system,Segoe UI,Roboto,Arial,sans-serif; background:var(--bg); color:var(--text);}
    a{color:inherit; text-decoration:none}
    .nav{height:58px; background:var(--nav); color:#fff; display:flex; align-items:center; justify-content:space-between; padding:0 18px; position:sticky; top:0;}
    .brand{display:flex; gap:10px; align-items:center; font-weight:700}
    .brand .logo{width:28px; height:28px; border-radius:8px; background:rgba(255,255,255,.14); display:grid; place-items:center;}
    .nav-left{display:flex; gap:16px; align-items:center}
    .nav-links{display:flex; gap:14px; align-items:center; color:rgba(255,255,255,.86); font-weight:600; font-size:14px}
    .nav-links a{padding:8px 10px; border-radius:10px}
    .nav-links a:hover{background:rgba(255,255,255,.10)}
    .nav-right{display:flex; gap:10px; align-items:center}
    .chip-link{color:rgba(255,255,255,.92); font-weight:700; font-size:14px; padding:8px 10px; border-radius:10px;}
    .chip-link:hover{background:rgba(255,255,255,.10)}
    .wrap{max-width:1040px; margin:26px auto; padding:0 16px;}
    .grid{display:grid; grid-template-columns: 1.25fr .9fr; gap:18px;}
    @media (max-width: 880px){ .grid{grid-template-columns: 1fr;} }
    .card{background:var(--card); border:1px solid var(--border); border-radius:var(--radius); box-shadow:var(--shadow); padding:16px;}
    .card h2{margin:0 0 4px 0; font-size:16px}
    .card p{margin:0 0 14px 0; color:var(--muted); font-size:13px}
    .form-row{display:grid; grid-template-columns:1fr; gap:10px}
    .field label{display:block; font-size:12px; color:var(--muted); margin:0 0 6px}
    .field input{width:100%; padding:11px 12px; border-radius:12px; border:1px solid var(--border); outline:none; font-size:14px; background:#fff;}
    .btn{display:inline-flex; align-items:center; justify-content:center; gap:8px; padding:10px 12px; border-radius:12px; border:1px solid transparent; font-weight:800; font-size:14px; cursor:pointer;}
    .btn-primary{background:var(--primary); color:#fff;}
    .btn-primary:hover{background:var(--primary2)}
    .btn-ghost{background:#fff; border-color:var(--border); color:var(--text);}
    .btn-ghost:hover{background:#f8fafc}
    .btn-block{width:100%}
    .footer{margin-top:60px; height:56px; background:var(--nav); color:rgba(255,255,255,.86); display:flex; align-items:center; justify-content:space-between; padding:0 18px;}
    .muted{color:var(--muted)}
    .mini{font-size:12px}

    table{width:100%; border-collapse:separate; border-spacing:0; overflow:hidden; border:1px solid var(--border); border-radius:12px;}
    th, td{padding:10px 12px; text-align:left; border-bottom:1px solid var(--border); font-size:13px; vertical-align:top;}
    th{background:#f8fafc; font-size:12px; color:#334155;}
    tr:last-child td{border-bottom:none;}
    .table-wrap{margin-top:18px;}
    .pill{display:inline-flex; padding:6px 10px; border-radius:999px; background:#eef2ff; color:#3730a3; font-weight:800; font-size:12px;}
  </style>
</head>

<body>
  <header class="nav">
    <div class="nav-left">
      <div class="brand">
        <div class="logo">✈</div>
        <div>Flight Reservation</div>
      </div>
      <nav class="nav-links">
        <a href="${pageContext.request.contextPath}/">Home</a>
        <a href="${pageContext.request.contextPath}/search-flights">Search Flights</a>
      </nav>
    </div>

    <div class="nav-right">
      <a class="chip-link" href="${pageContext.request.contextPath}/auth/signup">Sign Up</a>
       <a class="chip-link" href="${pageContext.request.contextPath}/auth/login">Login</a>
    </div>
  </header>

  <main class="wrap">
    <div class="grid">
      <section class="card">
        <h2>Search Flights</h2>
        <p>Find flights by source and destination.</p>

        <form action="${pageContext.request.contextPath}/search-flights" method="get" class="form-row">
          <div class="field">
            <label for="source">From</label>
            <input id="source" name="source" type="text" value="${param.source}" placeholder="Enter departure city" required />
          </div>

          <div class="field">
            <label for="destination">To</label>
            <input id="destination" name="destination" type="text" value="${param.destination}" placeholder="Enter destination city" required />
          </div>

          <button class="btn btn-primary" type="submit">Show Flights</button>
        </form>

        <p class="mini muted" style="margin-top:10px;">
          Tip: Search without signup. Booking asks you to sign up.
        </p>
      </section>

      <aside class="card">
        <h2>User Actions</h2>
        <p>Create an account to book flights.</p>

        <div class="form-row">
          <a class="btn btn-primary btn-block" href="${pageContext.request.contextPath}/auth/signup">Sign Up</a>
          <a class="btn btn-primary btn-block" href="${pageContext.request.contextPath}/auth/login">Login</a>
        </div>
      </aside>
    </div>

    <div class="card table-wrap">
      <h2>Available Flights</h2>
      <p>Results will appear here after search.</p>

      <c:choose>
        <c:when test="${empty flights}">
          <div class="mini muted">No flights to display.</div>
        </c:when>

        <c:otherwise>
          <table>
            <thead>
              <tr>
                <th>Flight</th>
                <th>Route</th>
                <th>Schedule</th>
                <th>Price</th>
                <th>Action</th>
              </tr>
            </thead>
            <tbody>
              <c:forEach var="f" items="${flights}">
                <tr>
                  <td><span class="pill">${f.flightNumber}</span></td>
                  <td>${f.source} → ${f.destination}</td>
                  <td>Dep: ${f.departureTime}<br/>Arr: ${f.arrivalTime}</td>
                  <td>${f.pricePerSeat}</td>
                  <td>
                    <a class="btn btn-primary" style="padding:8px 10px; font-size:13px;"
                       href="${pageContext.request.contextPath}/book?flightId=${f.flightId}">
                      Book
                    </a>
                  </td>
                </tr>
              </c:forEach>
            </tbody>
          </table>
        </c:otherwise>
      </c:choose>
    </div>
  </main>

  <footer class="footer">
    <div class="mini">Flight Reservation System</div>
    <div class="mini">© 2026 Flight Reservation. All rights reserved.</div>
  </footer>
</body>
</html>