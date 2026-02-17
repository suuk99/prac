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
<title>회원정보수정</title>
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
	}
	.button {
		padding: 1px 15px;	
	}
</style>

<script>
function modify() {
	let custname = document.insertform.custname;
	let phone = document.insertform.phone;
	let address = document.insertform.address;
	let joindate = document.insertform.joindate;
	let grade = document.insertform.grade;
	let city = document.insertform.city;
	
	if (custname.value.length == 0) {
		alert("회원성명이 입력되지 않았습니다.");
		custname.focus();
		return;
	}
	if (phone.value.length == 0) {
		alert("전화번호가 입력되지 않았습니다.");
		phone.focus();
		return;
	}
	if (address.value.length == 0) {
		alert("주소가 입력되지 않았습니다.");
		address.focus();
		return;
	}
	if (joindate.value.length == 0) {
		alert("가입일자가 입력되지 않았습니다.");
		joindate.focus();
		return;
	}
	if (grade.value.length == 0) {
		alert("고객등급이 입력되지 않았습니다.");
		grade.focus();
		return;
	}
	if (city.value.length == 0) {
		alert("도시코드가 입력되지 않았습니다.");
		city.focus();
		return;
	}
	
	alert("회원정보 수정이 완료 되었습니다!");
	document.insertform.submit();
}
</script>

</head>
<body>
<%@ include file="header.jsp" %>
<%
	//공통 코드
	request.setCharacterEncoding("utf-8");
	Connection conn = null;
	PreparedStatement pstmt = null;
	ResultSet rs = null;
	
	String custno = request.getParameter("custno");
	String custname = "";
	String phone = "";
	String address = "";
	String joindate = "";
	String grade = "";
	String city = "";
	
	if(request.getMethod().equals("POST")){

	    try{
	        conn = DB.getConnection();

	        String sql = "UPDATE member_tbl_02 SET "
	                   + "custname=?, phone=?, address=?, "
	                   + "joindate=?, grade=?, city=? "
	                   + "WHERE custno=?";

	        pstmt = conn.prepareStatement(sql);

	        pstmt.setString(1, request.getParameter("custname"));
	        pstmt.setString(2, request.getParameter("phone"));
	        pstmt.setString(3, request.getParameter("address"));
	        pstmt.setString(4, request.getParameter("joindate"));
	        pstmt.setString(5, request.getParameter("grade"));
	        pstmt.setString(6, request.getParameter("city"));
	        pstmt.setString(7, request.getParameter("custno"));

	        pstmt.executeUpdate();

	        response.sendRedirect("member.jsp");
	        return;

	    }catch(Exception e){
	        e.printStackTrace();
	    }
	}

	try {
		conn = DB.getConnection();
		String sql = "SELECT * FROM member_tbl_02 WHERE custno = " + custno;
		pstmt = conn.prepareStatement(sql);
		rs = pstmt.executeQuery();
		rs.next();
		
		//수정하기 전 기존 값을 렌더링
		custno = rs.getString("custno");
		custname = rs.getString("custname");
		phone = rs.getString("phone");
		address = rs.getString("address");
		joindate = rs.getString("joindate");
		grade = rs.getString("grade");
		city = rs.getString("city");
	} catch(Exception e) {
		e.printStackTrace();
	}
%>
<section>
<h2>홈쇼핑 회원 정보 수정</h2>

<form method="post" action="modify.jsp" name="insertform">
<table border="1">
	<tr>
		<th>회원번호</th>
		<td><input type="text" name="custno" value="<%=custno %>" readonly></td>
	</tr>
	<tr>
		<th>회원성명</th>
		<td><input type="text" name="custname" value="<%=custname %>"></td>
	</tr>
	<tr>
		<th>회원전화</th>
		<td><input type="text" name="phone" value="<%= phone %>"></td>
	</tr>
	<tr>
		<th>회원주소</th>
		<td><input type="text" name="address" size="40" value="<%= address %>"></td>
	</tr>
	<tr>
		<th>가입일자</th>
		<td><input type="text" name="joindate" value="<%= joindate%>"></td>
	</tr>
	<tr>
		<th>고객등급 [A:VIP B:일반 C:직원]</th>
		<td><input type="text" name="grade" value="<%= grade %>"></td>
	</tr>
	<tr>
		<th>도시코드</th>
		<td><input type="text" name="city" value="<%= city %>"></td>
	</tr>
	<tr>
		<th colspan="2">
			<input type="button" value="수정" onclick="modify()" class="button">
			<input type="button" value="조회" onclick="location.href='member.jsp'" class="button">
		</th>
	</tr>
</table>
</form>
</section>
<%@ include file="footer.jsp" %>
</body>
</html>