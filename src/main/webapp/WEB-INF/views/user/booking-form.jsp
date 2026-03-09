<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<style>
  .card{max-width:520px;margin:24px auto;padding:18px 18px 14px;border:1px solid #ddd;border-radius:10px;font-family:Arial;}
  .title{font-size:22px;font-weight:700;margin:0 0 14px;}
  .banner{background:#eaf4ff;border:1px solid #cfe6ff;border-radius:8px;padding:10px 12px;margin:10px 0 14px;}
  .field{margin:10px 0 12px;}
  .field label{display:block;font-weight:600;margin-bottom:6px;}
  .field input{width:100%;padding:10px;border:1px solid #ccc;border-radius:8px;}
  .muted{color:#666;font-size:12px;margin-top:6px;}
  .err{color:#c00;font-size:12px;margin-top:6px;}
  .btn{width:100%;padding:11px;border-radius:8px;border:0;cursor:pointer;font-weight:700}
  .btn-primary{background:#1e63ff;color:#fff;}
  .btn-secondary{background:#6c757d;color:#fff;margin-top:10px;text-decoration:none;display:block;text-align:center;padding:11px;}
</style>

<div class="card">
  <div class="title">Book Flight</div>

  <c:if test="${not empty error}">
    <div class="err">${error}</div>
  </c:if>

  <div class="banner">
    <b>Flight Number:</b> <c:out value="${flight.flightNumber}"/>
  </div>

  <form:form method="post" modelAttribute="bookingForm"
             action="${pageContext.request.contextPath}/booking/form">
    <form:hidden path="flightId"/>
    
    <div class="err">
    <form:errors path="*" />
  </div>

    <div class="field">
      <label>Journey Date *</label>
      <form:input path="journeyDate" type="date"/>
      <form:errors path="journeyDate" cssClass="err"/>
    </div>

    <div class="field">
      <label>Number of Passengers *</label>
      <form:input path="seats" type="number" min="1" max="10"/>
      <div class="muted">Maximum 10 passengers allowed</div>
      <form:errors path="seats" cssClass="err"/>
    </div>

    <button class="btn btn-primary" type="submit">Book Now</button>
    <a class="btn-secondary" href="${pageContext.request.contextPath}/user/user-dashboard">Back to Dashboard</a>
  </form:form>
</div>