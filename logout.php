<?php 
session_start();

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['confirm'])) {
    if ($_POST['confirm'] === 'yes') {
        session_unset();
        session_destroy();
        header('Location: login.php');
        exit;
    } else {
        header('Location: index.php'); 
        exit;
    }
}
?>
<!doctype html>
<html>
<head>
    <meta charset="utf-8">
    <title>Logout - Inventaris</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .container {
            background-color: #fff;
            padding: 40px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 400px;
            text-align: center;
        }
        h1 {
            color: #333;
            margin-bottom: 20px;
        }
        p {
            color: #666;
            margin-bottom: 20px;
        }
        button {
            padding: 10px 20px;
            margin: 0 10px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
        }
        .yes {
            background-color: #d9534f;
            color: #fff;
        }
        .yes:hover {
            background-color: #c9302c;
        }
        .no {
            background-color: #5cb85c;
            color: #fff;
        }
        .no:hover {
            background-color: #4cae4c;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Konfirmasi Logout</h1>
        <p>Yakin mau logout?</p>
        <form method="post">
            <button type="submit" name="confirm" value="yes" class="yes">Ya</button>
            <button type="submit" name="confirm" value="no" class="no">Tidak</button>
        </form>
    </div>
</body>
</html>