<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!-- /boards -->
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>BoardList</title>
    <%@ include file="../../common/common.jsp" %>
</head>
<body>
  <%@ include file="../../common/nav.jsp" %>
  <main class="container my-5">
    <h1> 게시판 </h1>
    
  <!-- 게시판 목록 -->
  <%@ include file="./BoardListAsyncComponent.jsp" %>
  
  <!-- 글쓰기 버튼 및 폼 -->
  <%@ include file="./BoardCreateAsyncComponent.jsp" %>
  
  <div id="boardDetailContainer" class="mt-4"></div>
  </main>
  
  <script>
    let currentOpenBoardId = null;
    let boardList;
  </script>
</body>
</html>