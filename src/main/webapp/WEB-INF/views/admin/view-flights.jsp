<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<style>
  :root{
    --bg:#f6f7fb; --card:#fff; --border:#e6e8ec; --text:#111827; --muted:#6b7280;
    --pill:#eef2ff; --shadow:0 10px 24px rgba(17,24,39,.08);
    --green:#046e38; --blue:#1e63ff;
  }
  body{margin:0;background:var(--bg);font-family:Arial,sans-serif;color:var(--text);}
  .nav{background:#101827;color:#fff;padding:10px 14px;display:flex;align-items:center;justify-content:space-between;}
  .nav-left{display:flex;align-items:center;gap:14px;}
  .brand{font-weight:900;}
  .nav a{color:#dbe2ff;text-decoration:none;font-weight:800;font-size:13px;}
  .nav a:hover{color:#fff;text-decoration:underline;}
  .nav-right{display:flex;align-items:center;gap:10px;}
  .profile{width:30px;height:30px;border-radius:999px;background:#2b3546;display:flex;align-items:center;justify-content:center;font-weight:900;}
  .badge{background:#f4c430;color:#111;padding:4px 10px;border-radius:999px;font-weight:900;font-size:12px;}

  .wrap{max-width:1150px;margin:22px auto;padding:0 14px;}
  .top{display:flex;align-items:flex-start;justify-content:space-between;gap:12px;flex-wrap:wrap;}
  h1{margin:0;font-size:22px;font-weight:900;}
  .btn{display:inline-block;background:#63666a;color:#fff;text-decoration:none;font-weight:900;font-size:13px;padding:10px 14px;border-radius:12px;}
  .banner{margin:12px 0;background:#dff4ff;border:1px solid #bfeaff;padding:12px 14px;border-radius:14px;font-weight:900;}
  .banner small{display:block;color:#0b2b73;font-weight:800;margin-top:4px;}

  .card{background:var(--card);border:1px solid var(--border);border-radius:16px;box-shadow:var(--shadow);overflow:hidden;}
  .tabs{display:flex;gap:8px;padding:12px;border-bottom:1px solid var(--border);background:#fafafa;}
  .tab{border:1px solid var(--border);background:#fff;padding:8px 12px;border-radius:999px;font-weight:900;font-size:13px;cursor:pointer;}
  .tab.active{background:var(--pill);border-color:#cfe0ff;color:#0b2b73;}
  .panel{display:none;padding:12px;}
  .panel.active{display:block;}
  .tw{overflow-x:auto;}
  table{width:100%;border-collapse:separate;border-spacing:0;min-width:1050px;}
  th,td{padding:12px 14px;border-bottom:1px solid var(--border);text-align:left;}
  th{background:#fafafa;color:var(--muted);font-size:13px;}
  tr:hover td{background:#fcfcff;}
  .pill{display:inline-block;padding:6px 10px;border-radius:999px;background:var(--pill);border:1px solid #cfe0ff;font-weight:900;color:#0b2b73;font-size:12px;}
  .money{color:var(--green);font-weight:900;}
  .empty{padding:16px;color:var(--muted);font-weight:800;}
</style>

<div class="nav">
  <div class="nav-left">
    <div class="brand">Flight Reservation</div>
    <a href="${pageContext.request.contextPath}/">Home</a>
    <a href="${pageContext.request.contextPath}/admin/add-flight">Add Flight</a>
    <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
  </div>
  <div class="nav-right">
    <div class="profile">A</div>
    <div class="badge">Admin</div>
    <a style="color:#fff;font-weight:900;text-decoration:none;" href="${pageContext.request.contextPath}/auth/logout">Logout</a>
  </div>
</div>

<div class="wrap">
  <div class="top">
    <div>
      <h1>Flight Journey Status</h1>
      <div class="banner">
        Current Date: <c:out value="${today}"/> | Current Time: <c:out value="${nowTime}"/>
        <small>Classification uses flight departure_time vs server time</small>
      </div>
    </div>
    <a class="btn" href="${pageContext.request.contextPath}/admin/dashboard">Back to Dashboard</a>
  </div>

  <div class="card">
    <div class="tabs">
      <button class="tab active" type="button" onclick="showPanel('up')">
        Upcoming Journeys (<c:out value="${upcoming.size()}"/>)
      </button>
      <button class="tab" type="button" onclick="showPanel('co')">
        Completed Journeys (<c:out value="${completed.size()}"/>)
      </button>
    </div>

    <div id="panel-up" class="panel active">
      <div class="tw">
        <table>
          <thead>
            <tr>
              <th>Flight #</th>
              <th>Route</th>
              <th>Departure</th>
              <th>Arrival</th>
              <th>Capacity</th>
              <th>Price/Seat</th>
            </tr>
          </thead>
          <tbody>
            <c:forEach var="f" items="${upcoming}">
              <tr>
                <td><span class="pill"><c:out value="${f.flightNumber}"/></span></td>
                <td><c:out value="${f.source}"/> → <c:out value="${f.destination}"/></td>
                <td><c:out value="${f.departureTime}"/></td>
                <td><c:out value="${f.arrivalTime}"/></td>
                <td><c:out value="${f.capacity}"/></td>
                <td class="money">₹<c:out value="${f.pricePerSeat}"/></td>
              </tr>
            </c:forEach>
            <c:if test="${empty upcoming}">
              <tr><td colspan="6" class="empty">No upcoming journeys found.</td></tr>
            </c:if>
          </tbody>
        </table>
      </div>
    </div>

    <div id="panel-co" class="panel">
      <div class="tw">
        <table>
          <thead>
            <tr>
              <th>Flight #</th>
              <th>Route</th>
              <th>Departure</th>
              <th>Arrival</th>
              <th>Capacity</th>
              <th>Price/Seat</th>
            </tr>
          </thead>
          <tbody>
            <c:forEach var="f" items="${completed}">
              <tr>
                <td><span class="pill"><c:out value="${f.flightNumber}"/></span></td>
                <td><c:out value="${f.source}"/> → <c:out value="${f.destination}"/></td>
                <td><c:out value="${f.departureTime}"/></td>
                <td><c:out value="${f.arrivalTime}"/></td>
                <td><c:out value="${f.capacity}"/></td>
                <td class="money">₹<c:out value="${f.pricePerSeat}"/></td>
              </tr>
            </c:forEach>
            <c:if test="${empty completed}">
              <tr><td colspan="6" class="empty">No completed journeys found.</td></tr>
            </c:if>
          </tbody>
        </table>
      </div>
    </div>

  </div>
</div>

<script>
  // Code Generated by Sidekick is for learning and experimentation purposes only.
  function showPanel(which){
    document.getElementById('panel-up').classList.remove('active');
    document.getElementById('panel-co').classList.remove('active');
    document.querySelectorAll('.tab').forEach(t => t.classList.remove('active'));
    if(which === 'up'){
      document.getElementById('panel-up').classList.add('active');
      document.querySelectorAll('.tab')[0].classList.add('active');
    } else {
      document.getElementById('panel-co').classList.add('active');
      document.querySelectorAll('.tab')[1].classList.add('active');
    }
  }
</script>