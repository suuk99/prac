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
<title>회원등록</title>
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
function check() {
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
	
	alert("회원등록이 완료 되었습니다!");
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
	
	//custno 초기화
	String custno = "";
	
	if(request.getMethod().equals("POST")){

	    try{
	        conn = DB.getConnection();

	        String sql = "INSERT INTO member_tbl_02 VALUES(?,?,?,?,?,?,?)";
	        pstmt = conn.prepareStatement(sql);

	        pstmt.setString(1, request.getParameter("custno"));
	        pstmt.setString(2, request.getParameter("custname"));
	        pstmt.setString(3, request.getParameter("phone"));
	        pstmt.setString(4, request.getParameter("address"));
	        pstmt.setString(5, request.getParameter("joindate"));
	        pstmt.setString(6, request.getParameter("grade"));
	        pstmt.setString(7, request.getParameter("city"));

	        pstmt.executeUpdate();

	        response.sendRedirect("index.jsp");
	        return;

	    }catch(Exception e){
	        e.printStackTrace();
	    }
	}
	
	try {
		//공통 코드
		conn = DB.getConnection();
		//회원정보등록 페이지에서 input에 회원번호 자동 입력 시키기 위해 가장 큰 회원번호 찾는 쿼리문
		String sql = "SELECT MAX(custno)+1 AS custno FROM member_tbl_02";
		//가장 큰 cuntno 찾는 쿼리문을 Statement 객체에 저장
		pstmt = conn.prepareStatement(sql);
		//쿼리문 실행 위해 ResultSet 객체 사용
		rs = pstmt.executeQuery();
		rs.next();
		//회원등록 페이지에서 회원번호 자동입력을 위함
		custno = rs.getString("custno");
	} catch(Exception e) {
		e.printStackTrace();
	}
%>
<section>
<h2>홈쇼핑 회원 등록</h2>

<form method="post" action="insert.jsp" name="insertform">
<table border="1">
	<tr>
		<th>회원번호 (자동발생)</th>
		<td><input type="text" name="custno" value="<%=custno %>" readonly></td>
	</tr>
	<tr>
		<th>회원성명</th>
		<td><input type="text" name="custname"></td>
	</tr>
	<tr>
		<th>회원전화</th>
		<td><input type="text" name="phone" placeholder="010-xxxx-xxxx"></td>
	</tr>
	<tr>
		<th>회원주소</th>
		<td><input type="text" name="address" size="40"></td>
	</tr>
	<tr>
		<th>가입일자</th>
		<td><input type="text" name="joindate" placeholder="20231202"></td>
	</tr>
	<tr>
		<th>고객등급 [A:VIP B:일반 C:직원]</th>
		<td><input type="text" name="grade" placeholder="A,B,C 중 입력"></td>
	</tr>
	<tr>
		<th>도시코드</th>
		<td><input type="text" name="city" placeholder="최대 2자리"></td>
	</tr>
	<tr>
		<th colspan="2">
			<input type="button" value="등록" onclick="check()" class="button">
			<input type="button" value="조회" onclick="location.href='member.jsp'" class="button">
		</th>
	</tr>
</table>
</form>
</section>
<%@ include file="footer.jsp" %>
</body>
</html>