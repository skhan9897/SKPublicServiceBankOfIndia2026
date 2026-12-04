<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Support & Live Chat | SK Public Service Bank of India</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body class="tricolor-flag-bg min-vh-100">

    <nav class="navbar navbar-expand-lg bank-header sticky-top">
        <div class="container">
            <a class="navbar-brand d-flex align-items-center" href="dashboard.jsp">
                <i class="bi bi-bank2 text-warning fs-2 me-2"></i>
                <div>
                    <span class="d-block lh-1 fw-bold">SK PUBLIC SERVICE BANK</span>
                </div>
            </a>
            <div class="collapse navbar-collapse" id="dashNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="dashboard.jsp">Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link" href="services.jsp">Services</a></li>
                    <li class="nav-item"><a class="nav-link active" href="support.jsp">Support &amp; Chat</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card p-4 shadow-lg border-0 rounded-4 bg-white">
                    <h4 class="fw-bold text-primary mb-3"><i class="bi bi-chat-dots-fill me-2"></i>Live Customer Support &amp; Grievance Redressal</h4>

                    <div class="p-3 bg-light rounded-3 mb-3" style="height:250px; overflow-y:auto;" id="chatBox">
                        <div class="alert alert-info py-2 fs-7 mb-2">
                            <strong>SK Support Bot:</strong> Welcome to SK Public Service Bank Support! How can we assist you today?
                        </div>
                    </div>

                    <form onsubmit="event.preventDefault(); sendChatMessage();">
                        <div class="input-group">
                            <input type="text" id="chatMsg" class="form-control" placeholder="Type your message or complaint..." required>
                            <button type="submit" class="btn btn-saffron fw-bold"><i class="bi bi-send-fill me-1"></i>Send</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script>
        function sendChatMessage() {
            const msg = document.getElementById('chatMsg').value;
            if (!msg.trim()) return;

            const box = document.getElementById('chatBox');
            box.innerHTML += `<div class="text-end mb-2"><span class="badge bg-primary fs-7 p-2">\${msg}</span></div>`;
            document.getElementById('chatMsg').value = '';

            setTimeout(() => {
                box.innerHTML += `<div class="alert alert-success py-2 fs-7 mb-2"><strong>Support Agent:</strong> Thank you for your inquiry. A support officer is reviewing your query. Ticket ID: #TCK-\${Date.now()}</div>`;
                box.scrollTop = box.scrollHeight;
            }, 800);
        }
    </script>
</body>
</html>
