<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="prac.com.DB"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>회원목록조회</title>
<style>
	section {
		background: lightblue;
		padding: 30px;
		height: 600px;
	}
	section h2 {
		text-align: center;
		margin-bottom: 50px;
	}
	table {
		margin-right: auto;
		margin-left: auto;
		text-align: center;
	}
	.width100 {
		width: 100px;
	}
	.width140 {
		width: 140px;
	}
	.width240 {
		width: 240px;
	}
</style>

</head>
<body>
<%@include file="header.jsp" %>
<section>
<h2>회원목록조회/수정</h2>
<form>
<table border="1">
	<tr>
		<th class="width100">회원번호</th>
		<th class="width100">회원성명</th>
		<th class="width140">전화번호</th>
		<th class="width240">주소</th>
		<th class="width140">가입일자</th>
		<th class="width140">고객등급</th>
		<th class="width140">거주지역</th>
	</tr>
<%
	request.setCharacterEncoding("utf-8");
	Connection conn = null;
	PreparedStatement pstmt= null;
	ResultSet rs = null;
	String grade = "";
	
	try {
		conn = DB.getConnection();
		String sql = "SELECT * FROM member_tbl_02 ORDER BY custno";
		pstmt = conn.prepareStatement(sql);
		rs = pstmt.executeQuery();
		
		while(rs.next()) {
			grade = rs.getString("grade");
			if (grade.equals("A")) {
				grade = "VIP";
			}
			if (grade.equals("B")) {
				grade = "일반";
			}
			if (grade.equals("C")) {
				grade = "직원";
			}
%>
			<tr>
				<td><a href="modify.jsp?custno=<%= rs.getString("custno")%>"><%= rs.getString("custno") %></a></td>
				<td><%= rs.getString("custname") %></td>
				<td><%= rs.getString("phone") %></td>
				<td><%= rs.getString("address") %></td>
				<td><%= rs.getString("joindate") %></td>
				<td><%= grade %></td>
				<td><%= rs.getString("city") %></td>
			</tr>	
<% 		
		}
	} catch(Exception e) {
		e.printStackTrace();
	}
%>
</table>
</form>
</section>
<%@include file="footer.jsp" %>
</body>
</html>