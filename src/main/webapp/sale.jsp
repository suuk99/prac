<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page import="prac.com.DB"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>회원매출조회</title>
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
	.width110 {
		width: 110px;
	}
</style>

</head>
<body>
<%@include file="header.jsp" %>
<section>
<h2>회원매출조회</h2>
<table border="1">
	<tr>
		<th class="width110">회원번호</th>
		<th class="width110">회원성명</th>
		<th class="width110">고객등급</th>
		<th class="width110">매출</th>
	</tr>
<%
	request.setCharacterEncoding("utf-8");
	Connection conn = null;
	Statement stmt = null;
	
	//grade 초기화
	String grade = "";
	
	try {
		conn = DB.getConnection();
		stmt = conn.createStatement();
		
		//회원 별로 매출 구하는 쿼리문
		String sql = "SELECT m1.custno, m1.custname, m1.grade, sum(m2.price) AS total " + 
			"FROM member_tbl_02 AS m1, money_tbl_02 AS m2 " + 
			"WHERE m1.custno = m2.custno " + 
			"GROUP BY m1.custno, m1.custname, m1.grade " + 
			"ORDER BY total DESC";
			
			ResultSet rs = stmt.executeQuery(sql);
			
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
					<td><%= rs.getString("custno") %></td>
					<td><%= rs.getString("custname") %></td>
					<td><%= grade %></td>
					<td><%= rs.getString("total") %></td>
				</tr>
<% 
			}
	} catch(Exception e) {
		e.printStackTrace();
	}
%>
</table>
</section>
<%@include file="footer.jsp" %>
</body>
</html>