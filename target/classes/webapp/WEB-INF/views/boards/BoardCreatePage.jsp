<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!-- /boards -->
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>BoardList</title>
    <%@ include file="../common/common.jsp" %>
</head>
<body>
  <!-- nav -->
  <%@ include file="../common/nav.jsp" %>
  
  <main class="container my-5">
    <h1> 게시글 작성 </h1>
    <form:form id="createBoardForm" modelAttribute="createBoardRequest" action="/boards/create" method="post">
      <!-- 제목 -->
      <div style="margin-bottom: 4vh">
        <label for="title" class="form-label">제목</label>
        <form:input path="title" id="title" cssClass="form-control" placeholder="제목을 입력하세요." />
      </div>
      
      <!-- 작성자 -->
      <div style="margin-bottom: 4vh">
        <label for="nickname" class="form-label">이름</label>
        <form:input path="nickname" id="nickname" cssClass="form-control" placeholder="작성자를 입력하세요." />
      </div>
      
      <!-- 내용 -->
      <div style="margin-bottom: 4vh">
        <label for="content" class="form-label">내용</label>
        <form:textarea path="content" id="content" cssClass="form-control" rows="7" placeholder="내용을 입력하세요." />
      </div>
      
      <!-- 버튼 -->
      <span>
        <button type="submit" class="btn btn-info btn-sm"> 작성 </button> 
      </span>
      
      <button type="button" onclick="location.href='/boards'" class="btn-primary btn-sm"> 목록 </button>
    </form:form>
  </main>
</body>
</html>