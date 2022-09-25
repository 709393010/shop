<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@include file="header.jsp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
	<title>新增活动</title>
	<link rel="stylesheet" type="text/css" href="/myvote/assets/bootstrap/css/bootstrap.min.css">
	<link rel="stylesheet" type="text/css" href="/myvote/assets/css/voteadd.css?time=123">
</head>
<body>
	<div class="d3">
		<div class="dh">在线投票>新增活动</div>
		<form action="${pageContext.request.contextPath}/vote/add" method="post" class="form-horzontal" enctype="multipart/form-data">
			<div class="main">
				<div class="d4">
					<div>
						<div class="title">活动名</div>
						<input type="text" name="name" class="form-control" placeholder="请输入活动名">
					</div>
					<div>
						<div class="title">开始时间</div>
						<input type="text" name="begin" class="form-control" placeholder="请输入开始时间">
					</div>
					<div>
						<div class="title">结束时间</div>
						<input type="text" name="end" class="form-control" placeholder="请输入结束时间">
					</div>
					<!-- <div class="votemethod">
						投票方式
							<input type="radio" name="vote" value="once" checked>&nbsp&nbsp一次
							<input type="radio" name="vote" value="everyday">&nbsp&nbsp每天
						
					</div> -->
					<div>
						<div class="title">个人投票次数</div>
						<input type="text" name="votenum" class="form-control">
					</div>
					<div>
						<div class="title">活动访问量</div>
						<input type="text" name="visitnum" class="form-control">
					</div>
					<!-- <div>
						<div class="title">活动信息</div>
						<input type="text" class="form-control">
					</div> -->
					<div>
						<div class="title">累计投票次数</div>
						<input type="text" name="totalnum" class="form-control">
					</div>
					<div>
						<div class="title">主题图片</div>
						<input type="file" name="logo" class="form-control">
					</div> 
					<div>
						<div class="title">活动规则</div>
						<input type="text" name="rule" size="8" placeholder="请输入活动规则">
					</div>
				</div>
				<div class="tijiao">
					<button class="btn btn-success" type="submit">提交</button>
					<a class="btn btn-default" href="list" role="button">返回</a>
				</div>
			</div>
			
			<!-- <div class="submit">
				<input type="submit" value="提交" />
			</div> -->
		</form>
		
	</div>
</body>
</html>