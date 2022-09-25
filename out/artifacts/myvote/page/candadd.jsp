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
		<div class="dh">在线投票>新增候选人</div>
		<form action="add" method="post" class="form-horzontal" enctype="multipart/form-data">
			<div class="main">
				<div class="d4">
					<div>
					<input type="hidden" name="vid" value="${param.vid }">
						<div class="title">编号</div>
						<input type="text" name="bh" class="form-control" placeholder="请输入编号">
					</div>
					<div>
						<div class="title">姓名</div>
						<input type="text" name="name" class="form-control" placeholder="请输入姓名">
					</div>
					<div>
						<div class="title">照片</div>
						<input type="file" name="logo" class="form-control">
					</div> 
					<div>
						<div class="title">得票数</div>
						<input type="text" name="ps" class="form-control">
					</div>
					<div>
						<div class="title">简介</div>
						<input type="text" name="info" size="8" placeholder="请输入简介">
					</div>
				</div>
				<div class="tijiao">
					<button class="btn btn-success" type="submit">提交</button>
					<a class="btn btn-default" href="list?vid=${param.vid }" role="button">返回</a>
				</div>
			</div>
			
		</form>
		
	</div>
</body>
</html>