<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@include file="header.jsp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>管理台，活动界面</title>
	<link rel="stylesheet" type="text/css" href="/myvote/assets/bootstrap/css/bootstrap.min.css">
	<link rel="stylesheet" type="text/css" href="/myvote/assets/css/manage.css?time=123">
</head>
<body>
	
	<form action="" method="post">
	<div class="d3">
		<div class="dh">在线投票>活动列表</div>

		<div class="main">
			<div>
				<a class="btn btn-success" href="add">新增活动</a>
				<div class="sch">
					<input  class="form-control" type="text" placeholder="请输入名字" />
					<button class="btn btn-primary">查询</button>
				</div>
			</div>
			<table class="table table-bordered table-hover">
				<thead>
					<tr class="success">
						<th>编号</th>
						<th>活动名</th>
						<th>总投票数</th>
						<th>开始时间</th>
						<th>结束时间</th>
						<th>操作</th>
					</tr>
				</thead>
				<tbody>
					<c:forEach items="${vs }" var="v">
					
						<tr>
							<td>${v.id }</td>
							<td>${v.name }</td>
							<td>${v.totalnum }</td>
							<td>${v.begin }</td>
							<td>${v.end }</td>
							<td >
								<a class="btn btn-danger btn-sm" href="javascript:if(confirm('确认删除该信息吗？'))location='del?id=${v.id }'">删除</a>
								<a class="btn btn-primary btn-sm" href="edit?id=${v.id}">编辑</a>
								<a class="btn btn-info btn-sm" href="/myvote/cand/list?vid=${v.id }">候选人列表</a>
							</td>
						</tr>
					</c:forEach>
				</tbody>
			</table>

			<nav aria-label="Page navigation">
			  <ul class="pagination">
			    <li>
			      <a href="#" aria-label="Previous">
			        <span aria-hidden="true">&laquo;</span>
			      </a>
			    </li>
			    <li><a href="#">1</a></li>
			    <li><a href="#">2</a></li>
			    <li><a href="#">3</a></li>
			    <li><a href="#">4</a></li>
			    <li><a href="#">5</a></li>
			    <li>
			      <a href="#" aria-label="Next">
			        <span aria-hidden="true">&raquo;</span>
			      </a>
			    </li>
			  </ul>
			</nav>
		</div>
		</form>
	</div>
</body>
</html>