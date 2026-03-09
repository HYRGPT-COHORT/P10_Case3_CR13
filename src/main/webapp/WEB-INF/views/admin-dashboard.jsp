<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<style>
  :root{
    --bg:#f6f7fb; --card:#fff; --border:#e6e8ec; --text:#111827; --muted:#6b7280;
    --blue:#1e63ff; --blue2:#1557e6; --green:#046e38; --green2:#035b2f;
    --shadow:0 10px 24px rgba(17,24,39,.08);
  }
  body{margin:0;background:var(--bg);font-family:Arial,sans-serif;color:var(--text);}
  .nav{
    background:#101827;color:#fff;padding:10px 14px;display:flex;align-items:center;justify-content:space-between;
  }
  .brand{font-weight:900;letter-spacing:.2px;}
  .nav-left{display:flex;align-items:center;gap:14px;}
  .nav a{color:#dbe2ff;text-decoration:none;font-weight:800;font-size:13px;}
  .nav a:hover{color:#fff;text-decoration:underline;}
  .nav-right{display:flex;align-items:center;gap:10px;}
  .profile{
    width:30px;height:30px;border-radius:999px;background:#2b3546;display:inline-flex;align-items:center;justify-content:center;
    border:1px solid rgba(255,255,255,.18);font-weight:900;
  }
  .badge{
    background:#f4c430;color:#111;padding:4px 10px;border-radius:999px;font-weight:900;font-size:12px;
  }
  .dd{position:relative;}
  .dd-btn{
    background:#1b2433;border:1px solid rgba(255,255,255,.18);color:#fff;border-radius:10px;
    padding:8px 10px;font-weight:900;cursor:pointer;font-size:12px;
  }
  .dd-menu{
    position:absolute;right:0;top:42px;background:#fff;border:1px solid var(--border);border-radius:12px;min-width:160px;
    box-shadow:var(--shadow);display:none;overflow:hidden;
  }
  .dd:hover .dd-menu{display:block;}
  .dd-menu a{display:block;padding:10px 12px;color:#111827;text-decoration:none;font-weight:800;}
  .dd-menu a:hover{background:#f3f4f6;}
  .wrap{max-width:1100px;margin:22px auto;padding:0 14px;}
  .page-title{font-size:22px;font-weight:900;margin:0;}
  .sub{color:var(--muted);margin:6px 0 16px;font-size:13px;}
  .grid{display:grid;grid-template-columns:repeat(2, minmax(0,1fr));gap:14px;}
  @media (max-width: 900px){ .grid{grid-template-columns:1fr;} }
  .card{
    background:var(--card);border:1px solid var(--border);border-radius:16px;box-shadow:var(--shadow);
    padding:18px;display:flex;gap:14px;align-items:flex-start;
  }
  .icon{
    width:44px;height:44px;border-radius:14px;display:flex;align-items:center;justify-content:center;
    background:#eef2ff;border:1px solid #dbe2ff;font-weight:900;color:#1d4f91;
  }
  .card h3{margin:0;font-size:16px;}
  .card p{margin:6px 0 12px;color:var(--muted);font-size:13px;line-height:1.35;}
  .btn{
    display:inline-block;border-radius:12px;padding:10px 14px;font-weight:900;text-decoration:none;font-size:13px;
  }
  .btn-blue{background:var(--blue);color:#fff;}
  .btn-blue:hover{background:var(--blue2);}
  .btn-green{background:var(--green);color:#fff;}
  .btn-green:hover{background:var(--green2);}
</style>

<div class="nav">
  <div class="nav-left">
    <div class="brand">Flight Reservation</div>
    <a href="<c:url value='/'/>">Home</a>
    <a href="<c:url value='/admin/add-flight'/>">Add Flight</a>
    <a href="<c:url value='/admin/dashboard'/>">Dashboard</a>
  </div>

<div class="nav-right">
  <div class="profile">A</div>
  <div class="badge">Admin</div>

  <a class="logout-btn"
     style="color:#fff;font-weight:900;text-decoration:none;"
     href="${pageContext.request.contextPath}/auth/logout">
    Logout
  </a>
</div>
</div>

<div class="wrap">
  <h2 class="page-title">Admin Dashboard</h2>
  <div class="sub">Manage flights: add new flights or view existing flights.</div>

  <div class="grid">
    <div class="card">
      <div class="icon">＋</div>
      <div>
        <h3>Add New Flight</h3>
        <p>Create new flight routes and schedules for your airline.</p>
        <a class="btn btn-blue" href="<c:url value='/admin/add-flight'/>">Add Flight</a>
      </div>
    </div>

    <div class="card">
      <div class="icon">≡</div>
      <div>
        <h3>View Flights</h3>
        <p>View and manage all existing flight schedules and journeys.</p>
        <a class="btn btn-green" href="<c:url value='/admin/view-flights'/>">View Flights</a>
      </div>
    </div>
  </div>
</div>