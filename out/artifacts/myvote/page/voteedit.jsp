<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@include file="header.jsp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
	<title>修改活动</title>
	<link rel="stylesheet" type="text/css" href="/myvote/assets/bootstrap/css/bootstrap.min.css">
	<link rel="stylesheet" type="text/css" href="/myvote/assets/css/voteadd.css?time=123">
</head>
<body>
	<div class="d3">
		<div class="dh">在线投票>修改活动</div>
		<form action="${pageContext.request.contextPath}/vote/edit" method="post" class="form-horzontal" enctype="multipart/form-data">
			<div class="main">
				<div class="d4">
					<input type="hidden" name="id" value="${v.id }" >
					<div>
						<div class="title">活动名</div>
						<input type="text" name="name" value="${v.name }" class="form-control">
					</div>
					<div>
						<div class="title">开始时间</div>
						<input type="text" name="begin" value="${v.begin }" class="form-control">
					</div>
					<div>
						<div class="title">结束时间</div>
						<input type="text" name="end" value="${v.end }" class="form-control">
					</div>
					<!-- <div class="votemethod">
						投票方式
							<input type="radio" name="vote" value="once" checked>&nbsp&nbsp一次
							<input type="radio" name="vote" value="everyday">&nbsp&nbsp每天
						
					</div> -->
					<div>
						<div class="title">个人投票次数</div>
						<input type="text" name="votenum" value="${v.votenum }" class="form-control">
					</div>
					<div>
						<div class="title">活动访问量</div>
						<input type="text" name="visitnum" value="${v.visitnum }" class="form-control">
					</div>
					<div>
						<div class="title">累计投票次数</div>
						<input type="text" name="totalnum" value="${v.totalnum }" class="form-control">
					</div>
					<div>
						<div class="title">主题图片</div>
						<input type="file" name="logo" value="${v.logo }" class="form-control">
						<c:if test="${v.logo!='' && v.logo!=null}">
							<img src="/upload/${v.logo }" width="80px;" >
						</c:if>
					</div> 
					<div>
						<div class="title">活动规则</div>
						<input type="text" name="rule" value="${v.rule }" size="8">
					</div>
				</div>
				<div class="tijiao">
					<button class="btn btn-success" type="submit">提交</button>
					<a class="btn btn-default" href="list" role="button">返回</a>
				</div>
			</div>
		</form>
		
	</div>
</body>
</html>