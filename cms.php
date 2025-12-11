<?php
$conn = new mysqli("localhost", "root", "", "cms");
if($conn->connect_error){
    die("Ошибка: " . $conn->connect_error);
}
echo "Подключение успешно установлено";
//$conn->query("select * from `user`");

$sql = "SELECT * FROM user";
$result = $conn->query($sql);
?><br>
<?php foreach ($result as $row) :?>
Имя: <?php echo $row["name"]; ?><br>
Фамилия: <?php echo $row["surname"]; ?><br>
Роль: <?php echo $row["role"]; ?><br>
<hr>
<?php endforeach;?>


