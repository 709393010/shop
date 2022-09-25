<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
	<title>登录界面</title>
	<link rel="stylesheet" type="text/css" href="/myvote/assets/bootstrap/css/bootstrap.min.css">
	<link rel="stylesheet" type="text/css" href="/myvote/assets/css/login.css">
	
	<%
	response.setDateHeader("Expires", 0);
	response.setHeader("Cache-Control", "no-cache");
	response.setHeader("Pragma", "no-cache");
	%>
	<!-- <meta http-equiv="Cache-Control" content="no-cache, no-store, must-revalidate" />
	<meta http-equiv="Pragma" content="no-cache" />
	<meta http-equiv="Expires" content="0" /> -->
	

</head>

<body>

	<div class='info'>
		<c:if test="${param.code=='1' }">注册成功，请登录</c:if>
		<c:if test="${param.code=='2' }">登录失败，用户名或密码错误！</c:if>
		<c:if test="${param.code=='3' }">请先登录！</c:if>	
		<c:if test="${param.code=='4' }">退出成功，请重新登录！</c:if>	
	</div>
	<div class="login">
		<div class="t1">
			管理登录
		</div>
		<div class="t2">登录</div>
		<form action="/myvote/manage/login" method="post">
		  <div class="form-group">
		    <label >账号</label>
		    <input type="text" class="form-control" name="username" value="${username}" placeholder="username">
		  </div>
		  <div class="form-group">
		    <label >密码</label>
		    <input type="password" class="form-control" name="password" value="${password}" placeholder="password">
		  </div>
		  <div class="checkbox">
		    <label>
		      <input type="checkbox" name="rem" value="1" onclick="remForm()">记录密码
		    </label>
		  </div>
		  <button type="submit" class="btn btn-primary btn-block">登录</button>
		</form>

		<div class="btm">
			没有账号，<a href="/myvote/manage/reg">注册</a>
		</div>
	</div>
	
<!-- 	<script type="text/javascript">
		function remForm(){
			var v = document.querySelectorAll("input");
			var u = v[0].value;
			var	p = v[1].value;
			
			var d = new Date();
			d.setTime(d.getTime()+(7*24*60*60*1000));
			var expires = "expires="+d.toGMTString();
			  
			document.cookie  = username"="+u+";"+ expires;
			document.cookie  = username"="+p+";"+ expires;
		}
			
	</script> -->
</body>
</html>