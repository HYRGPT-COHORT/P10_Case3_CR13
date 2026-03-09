<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<style>
  :root{
    --border:#e6e8ec; --text:#111827; --muted:#6b7280; --bg:#f6f7fb;
    --blue:#1e63ff; --blue2:#1557e6; --red:#dc2626; --red2:#b91c1c;
    --chipOkBg:#e9f7ef; --chipOkBd:#cfe9d8; --chipOkTx:#046e38;
    --chipBadBg:#f3f4f6; --chipBadBd:#e5e7eb; --chipBadTx:#63666a;
  }
  body{background:var(--bg);}
  .page{max-width:1100px;margin:22px auto;padding:0 14px;font-family:Arial, sans-serif;color:var(--text);}
  .card{background:#fff;border:1px solid var(--border);border-radius:14px;box-shadow:0 6px 18px rgba(17,24,39,.06);}
  .header{padding:16px 18px;border-bottom:1px solid var(--border);display:flex;align-items:center;justify-content:space-between;gap:10px;}
  .header h2{margin:0;font-size:22px;}
  .sub{color:var(--muted);font-size:13px;margin-top:4px;}
  .table-wrap{overflow-x:auto;}
  table{width:100%;border-collapse:separate;border-spacing:0;min-width:820px;}
  thead th{
    text-align:left;font-size:13px;color:var(--muted);font-weight:700;
    padding:12px 14px;background:#fafafa;border-bottom:1px solid var(--border);
  }
  tbody td{padding:14px;border-bottom:1px solid var(--border);vertical-align:middle;}
  tbody tr:hover{background:#fcfcff;}
  .chip{
    display:inline-block;padding:6px 10px;border-radius:999px;
    font-size:12px;font-weight:800;letter-spacing:.2px;border:1px solid;
  }
  .chip.ok{background:var(--chipOkBg);border-color:var(--chipOkBd);color:var(--chipOkTx);}
  .chip.bad{background:var(--chipBadBg);border-color:var(--chipBadBd);color:var(--chipBadTx);}
  .btn{
    display:inline-block;border:1px solid transparent;border-radius:10px;
    padding:9px 12px;font-weight:800;text-decoration:none;cursor:pointer;
    font-size:13px;line-height:1;background:#fff;
  }
  .btn-primary{background:var(--blue);color:#fff;}
  .btn-primary:hover{background:var(--blue2);}
  .btn-danger{background:var(--red);color:#fff;}
  .btn-danger:hover{background:var(--red2);}
  .btn-disabled{background:#e5e7eb;color:#9ca3af;border-color:#e5e7eb;cursor:not-allowed;}
  .actions{display:flex;gap:10px;align-items:center;flex-wrap:wrap;}
  form{margin:0;}
  .footer{padding:14px 18px;display:flex;justify-content:flex-end;}
  .link{color:var(--blue);text-decoration:none;font-weight:800;}
  .link:hover{text-decoration:underline;}
</style>

<div class="page">
  <div class="card">
    <div class="header">
      <div>
        <h2>My Bookings</h2>
        <div class="sub">Only your bookings are shown here.</div>
      </div>
    </div>

    <div class="table-wrap">
      <table>
        <thead>
          <tr>
            <th>Booking ID</th>
            <th>Flight</th>
            <th>Journey Date</th>
            <th>Status</th>
            <th style="width:240px;">Actions</th>
          </tr>
        </thead>

        <tbody>
          <c:forEach var="b" items="${bookings}">
            <c:set var="isCancelled" value="${b.status eq 'CANCELLED'}"/>
            <tr>
              <td><strong><c:out value="${b.bookingId}"/></strong></td>
              <td><c:out value="${b.flightNumber}"/></td>
              <td><c:out value="${b.journeyDate}"/></td>
              <td>
                <c:choose>
                  <c:when test="${isCancelled}">
                    <span class="chip bad">CANCELLED</span>
                  </c:when>
                  <c:otherwise>
                    <span class="chip ok">CONFIRMED</span>
                  </c:otherwise>
                </c:choose>
              </td>

              <td>
                <div class="actions">
                  <a class="btn btn-primary"
                     href="${pageContext.request.contextPath}/user/bookings/${b.bookingId}/tickets">
                    View Tickets
                  </a>

                  <form method="post"
                        action="${pageContext.request.contextPath}/user/bookings/${b.bookingId}/cancel"
                        onsubmit="return confirm('Cancel this booking?');">
                    <c:choose>
                      <c:when test="${isCancelled}">
                        <button type="button" class="btn btn-disabled" disabled="disabled">Cancelled</button>
                      </c:when>
                      <c:otherwise>
                        <button type="submit" class="btn btn-danger">Cancel</button>
                      </c:otherwise>
                    </c:choose>
                  </form>
                </div>
              </td>
            </tr>
          </c:forEach>
        </tbody>

      </table>
    </div>

    <div class="footer">
      <a href="<c:url value='/user/user-dashboard'/>"class="btn-secondary">Back to Dashboard</a>
    </div>
  </div>
</div>