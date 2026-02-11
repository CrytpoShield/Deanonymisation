<%-- 
    Document   : Transaction_Graph
    Created on : 29 Aug, 2025
    
--%>

<%@page import="java.sql.ResultSet"%>
<%@page import="java.util.ArrayList"%>
<%@page import="connection.Dbconnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Transaction Graph</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
      <meta name="description" content="">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <link rel="stylesheet" href="assets/css/bootstrap-5.0.0-alpha-1.min.css">
        <link rel="stylesheet" href="assets/css/LineIcons.2.0.css">
        <link rel="stylesheet" href="assets/css/animate.css">
        <link rel="stylesheet" href="assets/css/main.css">
    <style>
     
        
        .chart-container {
            width: 80%;
            margin: auto;
            background: #fff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0px 2px 5px rgba(0,0,0,0.2);
        }
    </style>
</head>
<body>    
    
    
<%
    Integer id = (Integer) session.getAttribute("id");
    String name = (String) session.getAttribute("Email");

    if (id != null && name != null) {
        try {
            Dbconnection db = new Dbconnection();
            ResultSet userResult = db.Select("SELECT * FROM user_registration WHERE U_Id='" + id + "' AND Email='" + name + "'");
            if (userResult.next()) {
                String userName = userResult.getString("User_Name");

                ArrayList<String> labels = new ArrayList<String>();
                ArrayList<Integer> counts = new ArrayList<Integer>();

                // Group transactions by DATE only
                ResultSet graphRs = db.Select(
                    "SELECT DATE(Date_Time) as TxDate, COUNT(*) as TxCount " +
                    "FROM transactions WHERE User_Id='" + id + "' " +
                    "GROUP BY DATE(Date_Time) ORDER BY DATE(Date_Time) ASC"
                );

                while (graphRs.next()) {
                    labels.add(graphRs.getString("TxDate"));
                    counts.add(graphRs.getInt("TxCount"));
                }

                // Convert to JSON arrays
                StringBuilder labelJson = new StringBuilder("[");
                for (int i = 0; i < labels.size(); i++) {
                    labelJson.append("\"").append(labels.get(i)).append("\"");
                    if (i < labels.size() - 1) labelJson.append(",");
                }
                labelJson.append("]");

                StringBuilder countJson = new StringBuilder("[");
                for (int i = 0; i < counts.size(); i++) {
                    countJson.append(counts.get(i));
                    if (i < counts.size() - 1) countJson.append(",");
                }
                countJson.append("]");
%>
   
  <div class="preloader d-none">
            <div class="loader">
                <div class="ytp-spinner">
                    <div class="ytp-spinner-container">
                        <div class="ytp-spinner-rotator">
                            <div class="ytp-spinner-left">
                                <div class="ytp-spinner-circle"></div>
                            </div>
                            <div class="ytp-spinner-right">
                                <div class="ytp-spinner-circle"></div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- preloader end -->

        <!-- ========================= header start ========================= -->
        <header class="header navbar-area">
            <div class="container">
                <div class="row">
                    <div class="col-lg-12">
                        <nav class="navbar navbar-expand-lg">
                            <a class="navbar-brand" href="index.html">
                                <h2 style="color:#fff;">Crypto Shield</h2>
                            </a>
                            <button class="navbar-toggler" type="button" data-toggle="collapse"
                                    data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent"
                                    aria-expanded="false" aria-label="Toggle navigation">
                                <span class="toggler-icon"></span>
                                <span class="toggler-icon"></span>
                                <span class="toggler-icon"></span>
                            </button>

                            <div class="collapse navbar-collapse sub-menu-bar" id="navbarSupportedContent">
                                <ul id="nav" class="navbar-nav ml-auto">
                                    <li class="nav-item">
                                        <a class="page-scroll " href="User_Home.jsp">Home</a>
                                    </li>
                                    <li class="nav-item">
                                        <a class="page-scroll" href="Transaction.jsp">Transaction</a>
                                    </li>
                                    <li class="nav-item">
                                        <a class="page-scroll" href="Transaction_History.jsp"> History</a>
                                    </li>
                                    <li class="nav-item">
                                        <a class="page-scroll active" href="Transaction_Graph.jsp"> Graph</a>
                                    </li>    
                                    <li class="nav-item">
                                        <a class="page-scroll" href="Check_Transaction.jsp">Transaction Check</a>
                                    </li>    
                                    <li class="nav-item">
                                        <a class="page-scroll" href="User_Profile.jsp">Profile</a>
                                    </li>    
                                     <li class="nav-item">
                                        <a class="page-scroll" href="index.jsp">Log Out</a>
                                    </li>    
                                </ul>
                            </div> <!-- navbar collapse -->
                        </nav> <!-- navbar -->

                    </div>
                </div> <!-- row -->
            </div> <!-- container -->        
        </header>
        <!-- ========================= header end ========================= -->

          
             <%
            String msg = (String) session.getAttribute("msg");
            if (msg != null) {
        %>
        <script> alert("<%=msg%>");</script>
        <%
            }
            session.removeAttribute("msg");
        %>
        
        <!-- ========================= hero-section start ========================= -->
        <section id="home" class="hero-section">
            <div class="shapes">
                <div class="shape shape-1"></div>
                <div class="shape shape-2"></div>
                <div class="shape shape-3"></div>
            </div>
            <div class="container">
                <div class="row align-items-center">
                    <div class="col-xl-7 col-lg-7">
                        <div class="hero-content-wrapper">
                            <h1 class="text-white wow fadeInDown" data-wow-delay=".2s">View & verify every transaction with blockchain-backed transparency.</h1>
                            <p class="text-white wow fadeInLeft"  data-wow-delay=".4s">Every transaction is immutably recorded on the blockchain, enabling secure transfers while providing full traceability and oversight to detect suspicious activities.</p>

                        </div>
                    </div>
                    <div class="col-xl-5 col-lg-5">
                        <div class="hero-img">
                            <img src="assets/img/hb.png" alt="" class="wow fadeInRight"  data-wow-delay=".5s">
                        </div>
                    </div>
                </div>
            </div>
        </section>
        <!-- ========================= hero-section end ========================= -->



<h2  style="text-align:center; margin: 20px;"> Transaction Graph</h2>
    <div class="chart-container">
        <canvas id="transactionChart"></canvas>
    </div>
           

    <script>
        const labels = <%=labelJson.toString()%>;
        const data = <%=countJson.toString()%>;

        new Chart(document.getElementById('transactionChart'), {
            type: 'line',
            data: {
                labels: labels,
                datasets: [{
                    label: 'Number of Transactions',
                    data: data,
                    borderColor: '#0C6E69',
                    backgroundColor: 'rgba(12, 110, 105, 0.3)',
                    borderWidth: 2,
                    tension: 0.3,
                    fill: true
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: { display: true },
                    title: { display: true, text: 'Transactions Over Time' }
                },
                scales: {
                    x: { title: { display: true, text: 'Date' } },
                    y: { title: { display: true, text: 'Number of Transactions' }, beginAtZero: true }
                }
            }
        });
    </script>
 <!-- ========================= footer start ========================= -->
        <footer class="footer pt-100 img-bg" style="background-image: url(assets/img/footer.jpg)">
            <div class="container">
                <div class="row">
                    <div class="col-xl-4 col-lg-4 col-md-6">
                        <div class="footer-widget mb-60 wow fadeInLeft" data-wow-delay=".2s">
                            <a href="index.html" class="logo mb-40"><h2 style="color:#fff;">Crypto Shield</h2></a>
                            <p class="mb-30">Protecting your cryptocurrency transactions with blockchain-powered security for a transparent, traceable, and tamper-proof future.</p>
                            <div class="footer-social-links">
                                <ul>
                                    <li><a href="#"><i class="lni lni-facebook-filled"></i></a></li>
                                    <li><a href="#"><i class="lni lni-twitter-filled"></i></a></li>
                                    <li><a href="#"><i class="lni lni-linkedin-original"></i></a></li>
                                    <li><a href="#"><i class="lni lni-instagram-original"></i></a></li>
                                </ul>
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-2 col-lg-2 col-md-6">
                        <div class="footer-widget mb-60 wow fadeInUp" data-wow-delay=".4s">
                            <h4>Quick Links</h4>
                            <ul class="footer-links">
                                <li>
                                    <a href="javascript:void(0)">Home</a>
                                </li>
                                <li>
                                    <a href="javascript:void(0)">About</a>
                                </li>
                                <li>
                                    <a href="javascript:void(0)">Service</a>
                                </li>
                                <li>
                                    <a href="javascript:void(0)">Team</a>
                                </li>
                                <li>
                                    <a href="javascript:void(0)">Contact</a>
                                </li>
                            </ul>
                        </div>
                    </div>
                    <div class="col-xl-3 col-lg-3 col-md-6">
                        <div class="footer-widget mb-60 wow fadeInUp" data-wow-delay=".6s">
                            <h4>Our Services</h4>
                            <ul class="footer-links">
                                <li>
                                    <a href="javascript:void(0)">Secure Crypto Transactions</a>
                                </li>
                                <li>
                                    <a href="javascript:void(0)">Blockchain-Based Verification</a>
                                </li>
                                <li>
                                    <a href="javascript:void(0)">Transaction Monitoring</a>
                                </li>
                                <li>
                                    <a href="javascript:void(0)">Anomaly & Fraud Detection</a>
                                </li>
                                <li>
                                    <a href="javascript:void(0)">Admin Oversight & Analytics</a>
                                </li>
                            </ul>

                        </div>
                    </div>
                    <div class="col-xl-3 col-lg-3 col-md-6">
                        <div class="footer-widget mb-60 wow fadeInRight" data-wow-delay=".8s">
                            <h4>Get in Touch</h4>
                            <ul>
                                <li class="mb-30">
                                    <p>Email: support@cryptoshield.com <br>
                                        Phone: +91 98765 43210.</p>
                                </li>
                                <li>
                                    <p>Address: Chennai Central, <br> Anna Salai, Chennai, 600003.</p>
                                </li>
                            </ul>
                        </div>
                    </div>
                </div>               
            </div>
        </footer>
        <!-- ========================= footer end ========================= -->

     
        <%              }


} catch (Exception e) {
                    out.println("Error: " + e.getMessage());
                }
            } else {
                session.setAttribute("msg", "Session Out Please Login");
                response.sendRedirect("error.jsp");
            }
        %>
        

        <!-- ========================= scroll-top ========================= -->
        <a href="#" class="scroll-top">
            <i class="lni lni-chevron-up"></i>
        </a>

        <!-- ========================= JS here ========================= -->
        <script src="assets/js/bootstrap.bundle-5.0.0.alpha-1-min.js"></script>
        <script src="assets/js/contact-form.js"></script>
        <script src="assets/js/wow.min.js"></script>
        <script src="assets/js/main.js"></script>
</body>
</html>
