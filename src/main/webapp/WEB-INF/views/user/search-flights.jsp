<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%
  String ctx = request.getContextPath();

  Object flightsObj = request.getAttribute("flights");
  List<?> flights = (flightsObj instanceof List) ? (List<?>) flightsObj : Collections.emptyList();

  String source = (String) request.getAttribute("source"); if (source == null) source = "";
  String destination = (String) request.getAttribute("destination"); if (destination == null) destination = "";
  String journeyDate = (String) request.getAttribute("journeyDate"); if (journeyDate == null) journeyDate = "";

  Boolean loggedInObj = (Boolean) request.getAttribute("loggedIn");
  boolean loggedIn = (loggedInObj != null && loggedInObj.booleanValue());
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Flight Reservation - Search Flights</title>
  <style>
    :root{--bg:#f6f7fb;--card:#fff;--text:#0f172a;--muted:#64748b;--nav:#111827;--border:#e5e7eb;
      --primary:#5b5bd6;--primary2:#4b4bc2;--shadow:0 10px 24px rgba(15,23,42,.08);--radius:14px;}
    *{box-sizing:border-box} body{margin:0;font-family:system-ui,-apple-system,Segoe UI,Roboto,Arial,sans-serif;background:var(--bg);color:var(--text);}
    a{color:inherit;text-decoration:none}
    .nav{height:58px;background:var(--nav);color:#fff;display:flex;align-items:center;justify-content:space-between;padding:0 18px;}
    .brand{display:flex;gap:10px;align-items:center;font-weight:700}
    .brand .logo{width:28px;height:28px;border-radius:8px;background:rgba(255,255,255,.14);display:grid;place-items:center;}
    .nav-links{display:flex;gap:14px;align-items:center;color:rgba(255,255,255,.86);font-weight:600;font-size:14px}
    .nav-links a{padding:8px 10px;border-radius:10px} .nav-links a:hover{background:rgba(255,255,255,.10)}
    .wrap{max-width:1100px;margin:26px auto;padding:0 16px;}
    .row{display:grid;grid-template-columns:1fr 1fr;gap:14px;align-items:start;}
    @media (max-width: 920px){.row{grid-template-columns:1fr}}
    .card{background:var(--card);border:1px solid var(--border);border-radius:var(--radius);box-shadow:var(--shadow);padding:16px;}
    h2{margin:0 0 10px;font-size:16px}
    .field{margin:10px 0} .field label{display:block;font-size:12px;color:var(--muted);margin:0 0 6px}
    .field input{width:100%;padding:11px 12px;border-radius:12px;border:1px solid var(--border);outline:none;font-size:14px;background:#fff;}
    .field input:focus{border-color:rgba(91,91,214,.45);box-shadow:0 0 0 4px rgba(91,91,214,.12)}
    .btn{display:inline-flex;align-items:center;justify-content:center;padding:10px 12px;border-radius:12px;border:1px solid transparent;font-weight:800;font-size:14px;cursor:pointer;}
    .btn-primary{background:var(--primary);color:#fff;} .btn-primary:hover{background:var(--primary2)}
    .btn-ghost{background:#fff;border-color:var(--border);color:var(--text);} .btn-ghost:hover{background:#f8fafc}
    .actions{display:flex;gap:10px;flex-wrap:wrap}
    table{width:100%;border-collapse:separate;border-spacing:0;overflow:hidden;border:1px solid var(--border);border-radius:12px;background:#fff;}
    th,td{padding:10px 12px;font-size:13px;border-bottom:1px solid var(--border);text-align:left;vertical-align:middle;}
    th{background:#f8fafc;color:#334155;font-size:12px;text-transform:uppercase;letter-spacing:.03em;}
    tr:last-child td{border-bottom:none}
    .right{text-align:right}
    .muted{color:var(--muted)}
    .pill{display:inline-block;font-size:12px;color:#334155;background:#f8fafc;border:1px solid var(--border);padding:7px 10px;border-radius:999px;}
  </style>
</head>
<body>
  <header class="nav">
    <div class="brand"><div class="logo">✈</div><div>Flight Reservation</div></div>
    <nav class="nav-links">
      <a href="<%= ctx %>/">Home</a>
      <a href="<%= ctx %>/search-flights">Search Flights</a>

    </nav>
  </header>

  <main class="wrap">
    <div class="row">
      <section class="card">
        <h2>Search Flights</h2>
        <form id="searchForm" action="<%= ctx %>/search-flights" method="get">
          <div class="field">
            <label for="source">From</label>
            <input id="source" name="source" value="<%= source %>" placeholder="Enter departure city" required />
          </div>
          <div class="field">
            <label for="destination">To</label>
            <input id="destination" name="destination" value="<%= destination %>" placeholder="Enter destination city" required />
          </div>
        <%--   <div class="field">
            <label for="journeyDate">Journey Date (optional)</label>
            <input id="journeyDate" name="journeyDate" type="date" value="<%= journeyDate %>" />
          </div> --%>
          <div class="actions">
            <button class="btn btn-primary" type="submit">Search Flights</button>
            <a class="btn btn-ghost" href="<%= ctx %>/search-flights">Reset</a>
          </div>
        </form>
      </section>

      <section class="card">
        <h2>User Actions</h2>
        <p class="muted" style="margin:0 0 12px;">
          <% if (!loggedIn) { %>
            Please login to book flights and access your account.
          <% } else { %>
            You are logged in — you can book directly.
          <% } %>
        </p>
        <div style="margin-top:12px;">
          <span class="pill">Flights shown: <strong><%= flights.size() %></strong></span>
        </div>
      </section>
    </div>

    <div style="height:14px;"></div>

    <section class="card">
      <h2>Available Flights</h2>

      <table>
        <thead>
          <tr>
            <th>Flight</th>
            <th>Route</th>
            <th>Schedule</th>
            <th class="right">Price</th>
            <th class="right">Action</th>
          </tr>
        </thead>
        <tbody>
        <%
          if (flights == null || flights.isEmpty()) {
        %>
          <tr><td colspan="5" class="muted" style="padding:16px;">No flights found.</td></tr>
        <%
          } else {
            for (Object flight : flights) {
              Long flightId = null;
              String flightNo = "";
              String src = "";
              String dest = "";
              String dep = "";
              String arr = "";
              Double price = null;

              try { flightId = (Long) flight.getClass().getMethod("getFlightId").invoke(flight); } catch(Exception ignored) {}
              try { flightNo = String.valueOf(flight.getClass().getMethod("getFlightNumber").invoke(flight)); } catch(Exception ignored) {}
              try { src = String.valueOf(flight.getClass().getMethod("getSource").invoke(flight)); } catch(Exception ignored) {}
              try { dest = String.valueOf(flight.getClass().getMethod("getDestination").invoke(flight)); } catch(Exception ignored) {}
              try { dep = String.valueOf(flight.getClass().getMethod("getDepartureTime").invoke(flight)); } catch(Exception ignored) {}
              try { arr = String.valueOf(flight.getClass().getMethod("getArrivalTime").invoke(flight)); } catch(Exception ignored) {}
              try { price = (Double) flight.getClass().getMethod("getPricePerSeat").invoke(flight); } catch(Exception ignored) {}

              if (flightId == null) { 
            	    continue; 
            	  }

            	  String bookHref = ctx + "/book?flightId=" + flightId;

            	  // only keep this if you truly pass journeyDate through booking entry
            	  if (journeyDate != null && !journeyDate.isBlank()) {
            	    bookHref += "&journeyDate=" + java.net.URLEncoder.encode(journeyDate, "UTF-8");
            	  }

        %>
          <tr>
            <td><strong><%= flightNo %></strong></td>
            <td><%= src %> → <%= dest %></td>
            <td>
              <div>Dep: <%= dep %></div>
              <div>Arr: <%= arr %></div>
            </td>
            <td class="right"><%= (price == null ? "—" : String.format("$%.2f", price)) %></td>
            <td class="right">
              <a class="btn btn-primary" href="<%= bookHref %>">Book</a>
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

  <script>
    (function () {
      var form = document.getElementById('searchForm');
      form.addEventListener('submit', function (e) {
        var s = document.getElementById('source').value.trim();
        var d = document.getElementById('destination').value.trim();
        if (!s || !d) {
          e.preventDefault();
          alert('Please enter both From and To.');
        }
      });
    })();
  </script>
</body>
</html>
