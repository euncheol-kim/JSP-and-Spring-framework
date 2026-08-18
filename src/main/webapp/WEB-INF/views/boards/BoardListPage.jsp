<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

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
  
  <!-- Board List Header -->
  <main class="container my-5">
    <h1>
    	게시판
    </h1>
    
    <!-- Board List -->
    <%@ include file="./BoardListComponent.jsp" %>

    <a href="/boards/create">
      <button type="button" class="btn-success btn-sm" > 글쓰기 </button>
    </a>
  </main>
</body>
</html>