<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>首页展示</title>
<link rel="stylesheet" type="text/css" href="/myvote/assets/css/index.css?time=123">
</head>
<body>
	
	<div class="d1">
		<img src="/upload/${v.logo }">
	</div>
	<div class="d2">
		<div>
			投票总数<br>
			<span>${v.totalnum }</span>
		</div>
		<div>
			访问量<br>
			<span>${v.visitnum }</span>
		</div>
	</div>
	<div class="d3">
		<div>
			查看当前投票排名
		</div>
		<div>
			今天还可以投&nbsp<span>6</span>&nbsp票
		</div>
	</div>
	<div class="d4">
		<c:forEach items="${cs }" var="c">
			<div class="item">
				<span>
					<span id="_${c.id }">${c.ps }</span>票
				</span>
				<img src="/upload/${c.logo }">
				<div class="user">
					${c.bh }&nbsp${c.name }
				</div>
				<div class="tp" onclick="vote('${c.id}','${v.id }')">
					投票
				</div>
			</div>
		</c:forEach>
	
	</div>
	<div class="d5">
		<h3>活动规则</h3>
		<p>
			${v.rule }
		</p>
		<span>本活动由甲骨文学佳澳提供技术支持</span>
	</div>

	<div id="tc">
		<div>
			<div class="phone">
				<input type="text" name="phone" placeholder="请输入手机号">
				<span class='error'>请输入正确手机号</span>
			</div>
			
			<div class="yzm">
				<input type="number" name="yzm" placeholder="请输入验证码">
				<span class='showcount'><span>10</span>秒后可重发</span>
				<span class='showsend' onclick="sendyzm();">获取验证码</span><br>
				<span class='error'>验证码错误</span>
			</div>
			
			<div class="btn">
				<div onclick="checkcode();">确定</div>
				<div onclick="myclose()">关闭</div>
			</div>
		</div>
	</div>

	<script>
		
		var code;
		var ph='';//表示手机号，代表用户身份
		var timer;
		
		//判断验证码是否正确
		function checkcode(){
			var yzm = document.querySelector('input[name=yzm]').value;
			if(yzm && yzm==code){
				ph=tp;//身份验证通过，记录手机号。
				myclose();//关闭弹出框
			}else{
				document.querySelectorAll('.error')[1].style.display='block';
			}
			
		}
		//倒计时计数
		function startcount () {
			var sp = document.querySelector('.showcount span');
			if(sp.innerHTML=='0'){
				//取消定时器
				window.clearInterval(timer);
	
				//重新展示获取验证码
				document.querySelector('.showsend').style.display='inline-block';
				document.querySelector('.showcount').style.display='none';
				sp.innerHTML = 10;
			}
			sp.innerHTML = sp.innerHTML-1;
			 
		}
		//倒计时
		function mycount(){
			document.querySelector('.showsend').style.display='none';
			document.querySelector('.showcount').style.display='inline-block';
	
			//设置定时器
			//每隔1000毫秒，执行一次startcount
			timer = window.setInterval(startcount, 1000)
	
	
		}
	
		//发送验证码
		function sendyzm () {
			var phone = document.querySelector('input').value;
			if(phone==''){
				return;
			}
			//手机号是否正确，js正则表达式
			var myreg = /^[1][3-9][0-9]{9}$/;
			if( !myreg.test(phone)  ){
				document.querySelector('.error').style.display='block';
				return;
			}
	
			//倒计时
			mycount();
	
			//ajax请求后台发送验证码
			var xhr = new XMLHttpRequest();
			xhr.onreadystatechange = function(){
				if(xhr.readyState==4){
					var r = xhr.responseText;
					//字符串装JSON，
					r = JSON.parse(r);
					
					console.log(r);
					
					if(r.status=="OK"){
						code = r.code;//记录code
						tp = phone;
					}else{
						alert("短信发送失败，请稍后再试！");
					}
				}
			}
			
			xhr.open('get','sendsms?phone='+phone);
			xhr.send();
	
		}
	
	
		//展示弹出框
		function tan () {
			 var tc = document.querySelector("#tc");
			 tc.style.display='flex';
			 document.querySelector('body').style.overflow='hidden';
		}
	
		//关闭弹出框
		function myclose () {
			console.log(111)
			 var tc = document.querySelector("#tc");
			 tc.style.display='none';
			 document.querySelector('body').style.overflow='auto';
			
		}
	
		//投票动作
		function vote (id,vid) {
			if(ph==''){
				tan();//弹出框
				return ;
				
			}
			
			//投票操作
			console.log("进行投票");
			
			var xhr = new XMLHttpRequest();
			xhr.onreadystatechange = function(){
				if(xhr.readyState==4){
					var r = xhr.responseText;//响应结果都是字符串
					if(r=='true'){
						//总票数加一
						var n1 = document.querySelector('.d2 span');
						n1.innerHTML = parseInt(n1.innerHTML) + 1;
						
						//候选人票数加一
						var n2 = document.querySelector("#_"+id);
						n2.innerHTML = parseInt(n2.innerHTML) + 1;
						
					}else{
						
						alert('投票失败，请稍后再试！');
						
					}
				}
			}
			
			xhr.open('get','dovote?id='+id+"&vid="+vid);
			xhr.send();
			
		}


	</script>
	
</body>
</html>