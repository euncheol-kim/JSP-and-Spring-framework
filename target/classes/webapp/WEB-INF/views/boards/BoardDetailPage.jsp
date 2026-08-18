<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Insert title here</title>
  <%@ include file="../common/common.jsp" %>
</head>
<body>
  <%@ include file="../common/nav.jsp" %>
  
  <main class="container py-5 text-start">
    <h1> 게시글 상세 </h1>
    
    <!-- 컨텐츠 -->
    <div style="margin-bottom: 4vh"> <b>번호</b> ${board.id} </div>
    <div style="margin-bottom: 4vh"> <b>제목</b> ${board.title} </div>
    <div style="margin-bottom: 4vh"> <b>작성자</b> ${board.nickname} </div>
    
    <div style="margin-bottom: 4vh"> 
      <b> 내용 </b> <br> ${board.content}
    </div>
    
    <!-- 버튼  -->
    <button type="button" method="GET" class="btn-info btn-sm" onclick="location.href='/boards/modify/${board.id}'"> 수정 </button>
    <form action="/boards/delete/${board.id}" method="POST" style="display: inline-block;">
      <input type="hidden" name="_method" value="DELETE" />
      <button type="submit" class="btn-danger btn-sm"> 삭제 </button>
    </form>
    <button type="button" onclick="location.href='/boards'" class="btn-primary btn-sm"> 목록 </button>
   
  </main>
</body>
</html>