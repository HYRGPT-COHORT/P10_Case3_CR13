<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<style>
  .card{max-width:520px;margin:24px auto;padding:18px;border:1px solid #ddd;border-radius:10px;font-family:Arial;}
  .title{font-size:20px;font-weight:700;margin:0 0 6px;}
  .muted{color:#666;font-size:12px;margin:0 0 14px;}
  .field{margin:10px 0 12px;}
  .field label{display:block;font-weight:600;margin-bottom:6px;}
  .field input,.field select{width:100%;padding:10px;border:1px solid #ccc;border-radius:8px;}
  .err{color:#c00;font-size:12px;margin-top:6px;}
  .btn{width:100%;padding:11px;border-radius:8px;border:0;cursor:pointer;font-weight:700}
  .btn-primary{background:#1e63ff;color:#fff;}
  .bar{height:8px;background:#eee;border-radius:999px;overflow:hidden;margin-top:12px}
  .bar > div{height:8px;background:#1e63ff;width:0%}
</style>

<div class="card">
  <div class="title">Add Passenger ${paxIndex}</div>
  <div class="muted">Remaining passengers: ${paxTotal - paxIndex}</div>

  <form:form method="post" modelAttribute="passengerForm"
             action="${pageContext.request.contextPath}/booking/passenger">

    <div class="field">
      <label>Passenger Name *</label>
      <form:input path="passengerName" placeholder="Enter full name"/>
      <form:errors path="passengerName" cssClass="err"/>
    </div>

    <div class="field">
      <label>Age *</label>
      <form:input path="age" type="number" min="1" max="120"/>
      <form:errors path="age" cssClass="err"/>
    </div>

    <div class="field">
      <label>Gender *</label>
      <form:select path="gender">
        <form:option value="" label="Select Gender"/>
        <form:option value="Male" label="Male"/>
        <form:option value="Female" label="Female"/>
        <form:option value="Other" label="Other"/>
      </form:select>
      <form:errors path="gender" cssClass="err"/>
    </div>

    <button class="btn btn-primary" type="submit">
      <c:choose>
        <c:when test="${isLast}">Complete Booking</c:when>
        <c:otherwise>Add Passenger &amp; Continue</c:otherwise>
      </c:choose>
    </button>

    <div class="bar">
      <div style="width:${(paxIndex * 100) / paxTotal}%;"></div>
    </div>
    <div class="muted">Passenger ${paxIndex} of ${paxTotal}</div>
  </form:form>
</div>

