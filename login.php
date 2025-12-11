<!-- <!DOCTYPE html> -->
<html>
<head>
<title>test-version</title>
<meta charset="utf-8">
</head>
<body>
<h2>Введи свои данные:</h2>
<form action="login.php" method="POST">
<p>Введите логин: <input type="text" name="login" /></p>
<p>Введите пароль: <input type="text" name="password" /></p>
<input type="submit" value="Отправить">
</form>
<?php
$login = "не определено";
$password = "не определен";
if(isset($_POST["login"])){
  
    $name = $_POST["login"];
}
if(isset($_POST["password"])){
  
    $age = $_POST["password"];
}
echo "Логин: $name <br> Пароль: $age";
?>
</body>
</html>