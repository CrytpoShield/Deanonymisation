<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Disable caching
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>IP Blocked</title>
    <script>
        (function () {
            // Push state multiple times to "fill" history
            for (let i = 0; i < 55; i++) {
                history.pushState(null, "", location.href);
            }

            // Trap back button
            window.onpopstate = function () {
                history.pushState(null, "", location.href);
                alert("Your IP is blocked. You cannot go back.");
            };
        })();
    </script>
</head>
<style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: linear-gradient(135deg, #ff0000, #660000);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            text-align: center;
            color: white;
        }

        .container {
            background: rgba(0, 0, 0, 0.8);
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 20px rgba(255, 0, 0, 0.8);
            max-width: 500px;
        }

        h1 {
            font-size: 40px;
            color: #ff4d4d;
            text-shadow: 2px 2px 10px red;
            margin-bottom: 10px;
        }

        p {
            font-size: 18px;
            margin-bottom: 15px;
        }

        .warning-icon {
            font-size: 60px;
            color: yellow;
            text-shadow: 2px 2px 10px yellow;
        }

        .blink {
            animation: blink 1s infinite;
        }

        @keyframes blink {
            50% { opacity: 0.5; }
        }

        .home-button {
            display: inline-block;
            margin-top: 15px;
            padding: 10px 20px;
            font-size: 18px;
            font-weight: bold;
            color: white;
            background: red;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: 0.3s;
            text-decoration: none;
        }

        .home-button:hover {
            background: darkred;
            box-shadow: 0 0 10px white;
        }
    </style>
<body>   
     <div class="container">
        <div class="warning-icon">⚠️</div>
        <h1 class="blink">ACCESS DENIED!</h1>
        <p>Sorry, your IP has been blocked by the administrator.</p>
        
       
    </div>
</body>
</html>
