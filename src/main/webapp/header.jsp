<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>header</title>
<style>
	body {
		margin: 0;
		paddig: 0;
	}
	header {
		background: darkblue;
		text-align: center;
		color: white;
		padding: 10px 0;
	}
	nav {
		background: blue;
		padding: 0.1px 0;
	}
	ul li {
		list-style: none;
		display: inline-block;
		margin: 0 30px;
	}
	a {
		color: white;
		text-decoration: none;
		font-size: 1.1rem;
		font-weight: bold;
	}
</style>
</head>
<body>
<header>
	<h1>쇼핑몰 회원관리 ver 1.0</h1>
</header>
<nav>
	<ul>
		<li><a href="insert.jsp">회원등록</a></li>	
		<li><a href="member.jsp">회원목록조회/수정</a></li>	
		<li><a href="sale.jsp">회원매출조회</a></li>	
		<li><a href="index.jsp">홈으로</a></li>	
	</ul>
</nav>
</body>
</html>