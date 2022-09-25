<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<link rel="stylesheet" type="text/css" href="/myvote/assets/bootstrap/css/bootstrap.min.css">
	<link rel="stylesheet" type="text/css" href="/myvote/assets/css/manage.css&123">
</head>
<body>
<div class="d1">
		<div>
			在线投票系统
		</div>
		<div class="logout">
			<a class="btn btn-danger" href="/myvote/logout" role="button">退出</a>
		</div>
		<div>
			欢迎你，jack
		</div>
	</div>
	<div class="d2">
		<div class="logo">
			<img src="/myvote/assets/tupian/2.jpg" alt="">
			<div>jack</div>
		</div>
		<div class="its">
			<div>
				<span class="glyphicon glyphicon-folder-open"></span>
				<span>在线投票</span>
				<span class="glyphicon glyphicon-triangle-right"></span>
			</div>
			<div>
				<span class="glyphicon glyphicon-transfer"></span>
				<a href="/myvote/vote/list">活动列表</a>
				<span class="glyphicon glyphicon-triangle-right"></span>
			</div>
			<div>
				<span class="glyphicon glyphicon-user"></span>
				<span>候选人列表</span>
				<span class="glyphicon glyphicon-triangle-right"></span>
			</div>
			<div>
				<span class="glyphicon glyphicon-volume-down"></span>
				<span>新增活动</span>
				<span class="glyphicon glyphicon-triangle-right"></span>
			</div>
		</div>
	</div>
</body>
</html>