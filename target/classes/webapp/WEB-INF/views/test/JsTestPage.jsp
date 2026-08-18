<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Insert title here</title>
  <%@ include file="../common/common.jsp" %>
</head>
<body>
  <!-- nav -->
  <%@ include file="../common/nav.jsp" %>

  <!-- 구구단 테스트 -->
  <%@ include file="./GuguDan.jsp"  %>
   
  <hr>
  
  <!-- 색상 변경 테스트 -->
  <%@ include file="./ColorChange.jsp"  %>
  
  <hr>
  
  <!-- 표에 숫자 나타내기  -->
  <%@ include file="./Matrix.jsp" %>

</body>
</html>