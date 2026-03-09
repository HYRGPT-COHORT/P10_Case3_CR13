<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<style>
  :root{
    --bg:#f6f7fb; --card:#fff; --border:#e6e8ec; --text:#111827; --muted:#6b7280;
    --blue:#1e63ff; --blue2:#1557e6;
    --chipOkBg:#e9f7ef; --chipOkTx:#046e38; --chipBadBg:#f3f4f6; --chipBadTx:#63666a;
  }
  body{background:var(--bg);}
  .page{max-width:1100px;margin:22px auto;padding:0 14px;font-family:Arial, sans-serif;color:var(--text);}
  .top{display:flex;align-items:flex-end;justify-content:space-between;gap:12px;margin-bottom:12px;}
  .title{margin:0;font-size:26px;font-weight:900;}
  .subtitle{margin:6px 0 0;color:var(--muted);font-size:13px;}
  .btn{
    display:inline-block;border-radius:10px;padding:10px 14px;font-weight:900;text-decoration:none;
    background:var(--blue);color:#fff;font-size:13px;
  }
  .btn:hover{background:var(--blue2);}

  .grid{display:grid;grid-template-columns:repeat(2, minmax(0, 1fr));gap:14px;}
  @media (max-width: 900px){ .grid{grid-template-columns:1fr;} }

  .ticket{
    background:var(--card); border:1px solid var(--border); border-radius:14px;
    box-shadow:0 6px 18px rgba(17,24,39,.06); overflow:hidden;
  }
  .ticket-head{
    background:var(--blue); color:#fff; padding:12px 14px; display:flex; align-items:center; justify-content:space-between;
    font-weight:900;
  }
  .pnr{
    background:rgba(255,255,255,.18);
    border:1px solid rgba(255,255,255,.35);
    padding:6px 10px; border-radius:999px; font-weight:900; letter-spacing:.4px;
    font-size:12px;
  }
  .section{padding:14px;}
  .section-title{font-weight:900;margin:0 0 10px;font-size:13px;color:#0b2b73;}
  .row{display:flex;gap:12px;justify-content:space-between;flex-wrap:wrap;margin:8px 0;}
  .field{min-width:180px;}
  .label{display:block;color:var(--muted);font-size:12px;margin-bottom:4px;}
  .value{font-weight:900;font-size:14px;}
  .seat{
    display:inline-block;background:#e8f0ff;color:#0b2b73;border:1px solid #cfe0ff;
    padding:6px 10px;border-radius:10px;font-weight:900;
  }
  .chip{
    display:inline-block;padding:6px 10px;border-radius:999px;font-size:12px;font-weight:900;
  }
  .chip.active{background:var(--chipOkBg);color:var(--chipOkTx);}
  .chip.cancelled{background:var(--chipBadBg);color:var(--chipBadTx);}
  .empty{
    background:#fff;border:1px dashed var(--border);border-radius:14px;padding:18px;color:var(--muted);
  }
</style>

<div class="page">
  <div class="top">
    <div>
      <h1 class="title">My Tickets</h1>
      <div class="subtitle">Booking ID: <strong><c:out value="${bookingId}"/></strong></div>
    </div>
    <a class="btn" href="${pageContext.request.contextPath}/user/my-bookings">Back</a>
  </div>

  <c:if test="${empty tickets}">
    <div class="empty">No tickets found for this booking.</div>
  </c:if>

  <div class="grid">
    <c:forEach var="t" items="${tickets}">
      <div class="ticket">
        <div class="ticket-head">
          <div>Flight Ticket</div>
          <div class="pnr">PNR <c:out value="${t.pnrNo}"/></div>
        </div>

        <div class="section">
          <div class="section-title">Passenger Information</div>
          <div class="row">
            <div class="field">
              <span class="label">Name</span>
              <div class="value"><c:out value="${t.passengerName}"/></div>
            </div>
            <div class="field">
              <span class="label">Gender</span>
              <div class="value"><c:out value="${t.gender}"/></div>
            </div>
            <div class="field">
              <span class="label">Age</span>
              <div class="value"><c:out value="${t.age}"/> years</div>
            </div>
          </div>

          <div class="section-title" style="margin-top:14px;">Travel Information</div>
          <div class="row">
            <div class="field">
              <span class="label">Journey Date</span>
              <div class="value"><c:out value="${t.journeyDate}"/></div>
            </div>
            <div class="field">
              <span class="label">Seat Number</span>
              <div class="value"><span class="seat"><c:out value="${t.seatNo}"/></span></div>
            </div>
            <div class="field">
              <span class="label">Status</span>
              <c:choose>
                <c:when test="${t.status eq 'ACTIVE'}">
                  <span class="chip active">ACTIVE</span>
                </c:when>
                <c:otherwise>
                  <span class="chip cancelled">CANCELLED</span>
                </c:otherwise>
              </c:choose>
            </div>
          </div>

          <div class="section-title" style="margin-top:14px;">Booking Details</div>
          <div class="row">
            <div class="field">
              <span class="label">Booking ID</span>
              <div class="value">#<c:out value="${bookingId}"/></div>
            </div>
          </div>
        </div>
      </div>
    </c:forEach>
  </div>
</div>