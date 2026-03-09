<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<style>
  .card{max-width:520px;margin:24px auto;padding:18px;border:1px solid #ddd;border-radius:10px;font-family:Arial;text-align:center;}
  .ok{background:#e9f7ef;border:1px solid #cfe9d8;border-radius:8px;padding:12px;margin:10px 0;}
  .id{font-weight:800;}
  a{display:inline-block;margin-top:12px;text-decoration:none;color:#1e63ff;font-weight:700;}

  .actions{margin-top:12px; display:flex; gap:10px; justify-content:center; flex-wrap:wrap;}
  .print-btn{
    appearance:none;
    border:1px solid #c9c9c9;
    background:#f4f4f4;
    color:#222;
    padding:10px 14px;
    border-radius:8px;
    font-weight:700;
    cursor:pointer;
  }
  .print-btn:hover{background:#ededed;}
  .print-btn:active{transform:translateY(1px);}

  @media print{
    .actions{display:none;}
    .card{border:none;}
  }
</style>

<div class="card">
  <div class="ok">
    <div style="font-size:18px;font-weight:800;">Booking Confirmed!</div>
    <div>Booking ID: <span class="id"><c:out value="${bookingId}"/></span></div>
  </div>

  <div class="actions">
    <button type="button" onclick="window.print()" class="print-btn">Print Confirmation</button>

    <a href="<c:url value='/user/user-dashboard'/>"class="btn-secondary">Back to Dashboard</a>
  </div>
</div>