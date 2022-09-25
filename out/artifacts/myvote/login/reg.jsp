<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
	<title>注册界面</title>
	<link rel="stylesheet" type="text/css" href="/myvote/assets/bootstrap/css/bootstrap.min.css">
	<link rel="stylesheet" type="text/css" href="/myvote/assets/css/login.css">
</head>
<body>

	<div class='info'>
		<c:if test="${param.code=='1' }">注册失败，该账号已存在</c:if>
	</div>
	<div class="login">
		<div class="t1">
			管理登录
		</div>
		<div class="t2">注册</div>
		<form action="/myvote/manage/reg" method="post" onsubmit="return checkForm();">
		  <div class="form-group">
		    <label >账号</label>
		    <input type="text" class="form-control" name="username" placeholder="username" onblur="checkUser();">
		  	<span class="help-block"></span>
		  </div>
		  <div class="form-group">
		    <label >密码</label>
		    <input type="password" class="form-control" name="password" placeholder="password">
		  </div>
		  <div class="form-group">
		    <label >确认密码</label>
		    <input type="password" class="form-control" placeholder="password">
		  </div>
		  <button type="submit" class="btn btn-primary btn-block">注册</button>
		</form>

		<div class="btm">
			已有账号，请<a href="/myvote/manage/login">登录</a>
		</div>
	</div>
	
	<script>
	
		var existUser = false;
		
		var d = new Date();
		  d.setTime(d.getTime()+(exdays*24*60*60*1000));
		  var expires = "expires="+d.toGMTString();
		  document.cookie = cname + "=" + cvalue + "; " + expires;
		
		function checkForm(){
			var ps = document.querySelectorAll("input[type='password']");
			var b = ps[0].value == ps[1].value;
			var d = new Date();
			d.setTime(d.getTime()+(7*24*60*60*1000));
			var expires = "expires="+d.toGMTString();
			if(!b){
				document.querySelector('.info').innerHTML='两次输入的密码不相同'
			}
			//账号冲突
			if(existUser){
				document.querySelector('.info').innerHTML='账号已存在，请重新输入'
			}
			//密码相同，并且账号不存在，才返回true
			return b&&!existUser;
		}
		
		function checkUser(){
			//默认选择第一个input
			var v = document.querySelector("input").value;
			if(v==''){
				return;
			}
			
			//@1 创建对象
			var xhr  = new XMLHttpRequest();
			
			//@2 设置回调
			//当接收到相应是执行function
			xhr.onreadystatechange = function(){
				
				if(xhr.readyState == 4){
					//js处理结果
					var exist = xhr.responseText;//相应结果都是字符串
					var hp = document.querySelector('.help-block');
					
					if(exist=='false'){
						hp.style.color='green';
						hp.innerHTML='该账号可用';
						existUser = false;
					}else{
						hp.style.color='red';
						hp.innerHTML='该账号已存在，请重新输入';
						existUser = true;
					}
				}
			}
			
			//@3 绑定请求地址，请求参数
			xhr.open('get','check?username='+v);
			
			//@4 发起请求
			xhr.send();
		}
		
	</script>
</body>
</html>