<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<style>
  :root{
    --bg:#f6f7fb; --card:#fff; --border:#e6e8ec; --text:#111827; --muted:#6b7280;
    --blue:#1e63ff; --blue2:#1557e6; --danger:#dc2626;
    --shadow:0 10px 24px rgba(17,24,39,.08);
  }
  body{margin:0;background:var(--bg);font-family:Arial,sans-serif;color:var(--text);}
  .nav{background:#101827;color:#fff;padding:10px 14px;display:flex;align-items:center;justify-content:space-between;}
  .brand{font-weight:900;}
  .nav-left{display:flex;align-items:center;gap:14px;}
  .nav a{color:#dbe2ff;text-decoration:none;font-weight:800;font-size:13px;}
  .nav a:hover{color:#fff;text-decoration:underline;}
  .nav-right{display:flex;align-items:center;gap:10px;}
  .profile{width:30px;height:30px;border-radius:999px;background:#2b3546;display:flex;align-items:center;justify-content:center;font-weight:900;}
  .badge{background:#f4c430;color:#111;padding:4px 10px;border-radius:999px;font-weight:900;font-size:12px;}
  .wrap{max-width:980px;margin:22px auto;padding:0 14px;}
  .card{background:var(--card);border:1px solid var(--border);border-radius:16px;box-shadow:var(--shadow);padding:18px;}
  .title{margin:0 0 6px;font-size:20px;font-weight:900;}
  .sub{margin:0 0 16px;color:var(--muted);font-size:13px;}
  .grid{display:grid;grid-template-columns:repeat(2, minmax(0,1fr));gap:12px;}
  @media (max-width: 900px){ .grid{grid-template-columns:1fr;} }
  .field label{display:block;font-weight:900;font-size:13px;margin:6px 0;}
  .control{
    width:100%;box-sizing:border-box;border:1px solid var(--border);border-radius:12px;padding:11px 12px;
    outline:none;background:#fff;font-weight:700;
  }
  .control:focus{border-color:#bfd1ff;box-shadow:0 0 0 4px rgba(30,99,255,.12);}
  .err{color:var(--danger);font-size:12px;margin-top:6px;font-weight:800;}
  .actions{display:flex;gap:10px;flex-wrap:wrap;margin-top:14px;}
  .btn{
    border:none;border-radius:12px;padding:11px 14px;font-weight:900;cursor:pointer;font-size:13px;
  }
  .btn-primary{background:var(--blue);color:#fff;}
  .btn-primary:hover{background:var(--blue2);}
  .btn-secondary{background:#6b7280;color:#fff;text-decoration:none;display:inline-flex;align-items:center;}
  .btn-secondary:hover{background:#566071;}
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
    <a style="color:#fff;font-weight:900;text-decoration:none;" href="<c:url value='/auth/logout'/>">Logout</a>
  </div>
</div>

<div class="wrap">
  <div class="card">
    <h2 class="title">Add Flight</h2>
    <p class="sub">All fields are mandatory. Flight Number must be unique.</p>

    <form:form method="post" modelAttribute="addFlightDto" action="${pageContext.request.contextPath}/admin/add-flight">
      <div class="grid">
        <div class="field">
          <label>Flight Number</label>
          <form:input path="flightNumber" cssClass="control" placeholder="Enter flight number"/>
          <form:errors path="flightNumber" cssClass="err"/>
        </div>

        <div class="field">
          <label>Capacity</label>
          <form:input path="capacity" cssClass="control" type="number" placeholder="e.g., 20"/>
          <form:errors path="capacity" cssClass="err"/>
        </div>

        <div class="field">
          <label>Source</label>
          <form:input path="source" cssClass="control" placeholder="Enter source city"/>
          <form:errors path="source" cssClass="err"/>
        </div>

        <div class="field">
          <label>Destination</label>
          <form:input path="destination" cssClass="control" placeholder="Enter destination city"/>
          <form:errors path="destination" cssClass="err"/>
        </div>

        <div class="field">
          <label>Departure Time (HH:mm)</label>
          <form:input path="departureTime" cssClass="control" placeholder="09:30"/>
          <form:errors path="departureTime" cssClass="err"/>
        </div>

        <div class="field">
          <label>Arrival Time (HH:mm)</label>
          <form:input path="arrivalTime" cssClass="control" placeholder="13:45"/>
          <form:errors path="arrivalTime" cssClass="err"/>
        </div>

        <div class="field" style="grid-column: 1 / -1;">
          <label>Price per Seat</label>
          <form:input path="pricePerSeat" cssClass="control" type="number" step="0.01" placeholder="e.g., 4999.00"/>
          <form:errors path="pricePerSeat" cssClass="err"/>
        </div>
      </div>

      <div class="actions">
        <button type="submit" class="btn btn-primary">Add Flight</button>
        <a class="btn" href="${pageContext.request.contextPath}/admin/dashboard">Back to Dashboard</a>
      </div>
    </form:form>
  </div>
</div>