 <%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%
  String ctx = request.getContextPath();

  // Controller should set: request.setAttribute("flights", List<Flight>);
  // and optionally: request.setAttribute("journeyDate", "YYYY-MM-DD");
  Object flightsObj = request.getAttribute("flights");
  List<?> flights = (flightsObj instanceof List) ? (List<?>) flightsObj : Collections.emptyList();

  String journeyDate = (String) request.getAttribute("journeyDate");
  if (journeyDate == null) journeyDate = request.getParameter("journeyDate");
  if (journeyDate == null) journeyDate = "";
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Flight Reservation - List Flights</title>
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
    .wrap{max-width:1100px; margin:26px auto; padding:0 16px;}
    .card{background:var(--card); border:1px solid var(--border); border-radius:var(--radius); box-shadow:var(--shadow); padding:16px;}
    h1{font-size:18px; margin:0 0 6px}
    p{margin:0 0 14px; color:var(--muted); font-size:13px}
    .topbar{display:flex; justify-content:space-between; align-items:center; gap:12px; flex-wrap:wrap}
    .pill{font-size:12px; color:#334155; background:#f8fafc; border:1px solid var(--border); padding:7px 10px; border-radius:999px;}
    .btn{display:inline-flex; align-items:center; justify-content:center; padding:9px 12px; border-radius:12px; border:1px solid transparent; font-weight:800; font-size:14px; cursor:pointer;}
    .btn-primary{background:var(--primary); color:#fff;}
    .btn-primary:hover{background:var(--primary2)}
    .btn-ghost{background:#fff; border-color:var(--border); color:var(--text);}
    .btn-ghost:hover{background:#f8fafc}
    table{width:100%; border-collapse:separate; border-spacing:0; overflow:hidden; border:1px solid var(--border); border-radius:12px;}
    th,td{padding:10px 12px; font-size:13px; border-bottom:1px solid var(--border); text-align:left; vertical-align:middle;}
    th{background:#f8fafc; color:#334155; font-size:12px; text-transform:uppercase; letter-spacing:.03em;}
    tr:last-child td{border-bottom:none}
    .empty{color:var(--muted); text-align:center; padding:18px}
    .right{text-align:right}
    .price{font-weight:800}
    .mini{font-size:12px; color:var(--muted)}
    .actions{display:flex; gap:8px; justify-content:flex-end; flex-wrap:wrap}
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
      <a href="<%= ctx %>/logout">Logout</a>
    </nav>
  </header>

  <main class="wrap">
    <section class="card">
      <div class="topbar">
        <div>
          <h1>Available Flights</h1>
          <p>Choose a flight to continue booking.</p>
        </div>
        <div class="actions">
          <span class="pill">Journey Date: <strong><%= (journeyDate.isBlank() ? "—" : journeyDate) %></strong></span>
          <a class="btn btn-ghost" href="<%= ctx %>/search-flights">Back</a>
        </div>
      </div>

      <table>
        <thead>
          <tr>
            <th>Flight No</th>
            <th>From</th>
            <th>To</th>
            <th>Departure</th>
            <th>Arrival</th>
            <th class="right">Capacity</th>
            <th class="right">Price/Seat</th>
            <th class="right">Action</th>
          </tr>
        </thead>
        <tbody>
        <%
          if (flights == null || flights.isEmpty()) {
        %>
          <tr><td class="empty" colspan="8">No flights found. Try different search.</td></tr>
        <%
          } else {
            for (Object o : flights) {
              // Works with getters: getFlightId(), getFlightNumber(), getSource(), getDestination(),
              // getDepartureTime(), getArrivalTime(), getCapacity(), getPricePerSeat()
              // (typical Flight model)
              Object flight = o;

              Long flightId = null;
              String flightNo = "";
              String src = "";
              String dest = "";
              String dep = "";
              String arr = "";
              Integer cap = null;
              Double price = null;

              try { flightId = (Long) flight.getClass().getMethod("getFlightId").invoke(flight); } catch(Exception ignored) {}
              try { flightNo = String.valueOf(flight.getClass().getMethod("getFlightNumber").invoke(flight)); } catch(Exception ignored) {}
              try { src = String.valueOf(flight.getClass().getMethod("getSource").invoke(flight)); } catch(Exception ignored) {}
              try { dest = String.valueOf(flight.getClass().getMethod("getDestination").invoke(flight)); } catch(Exception ignored) {}
              try { dep = String.valueOf(flight.getClass().getMethod("getDepartureTime").invoke(flight)); } catch(Exception ignored) {}
              try { arr = String.valueOf(flight.getClass().getMethod("getArrivalTime").invoke(flight)); } catch(Exception ignored) {}
              try { cap = (Integer) flight.getClass().getMethod("getCapacity").invoke(flight); } catch(Exception ignored) {}
              try { price = (Double) flight.getClass().getMethod("getPricePerSeat").invoke(flight); } catch(Exception ignored) {}

              String bookUrl = ctx + "/user/booking-form?flightId=" + (flightId == null ? "" : flightId)
                              + "&journeyDate=" + java.net.URLEncoder.encode(journeyDate, "UTF-8");
        %>
          <tr>
            <td><strong><%= flightNo %></strong></td>
            <td><%= src %></td>
            <td><%= dest %></td>
            <td><%= dep %></td>
            <td><%= arr %></td>
            <td class="right"><%= (cap == null ? "—" : cap) %></td>
            <td class="right price"><%= (price == null ? "—" : String.format("%.2f", price)) %></td>
            <td class="right">
              <a class="btn btn-primary" href="<%= bookUrl %>">Book</a>
              <div class="mini" style="margin-top:6px;">Login required</div>
            </td>
          </tr>
        <%
            }
          }
        %>
        </tbody>
      </table>
    </section>
  </main>
</body>
</html>
