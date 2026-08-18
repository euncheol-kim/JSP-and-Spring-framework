<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>게시글 수정</title>
  <%@ include file="../common/common.jsp" %>
</head>
<body>
  <%@ include file="../common/nav.jsp" %>
  <main class="container py-5 text-start">
    <h1>게시글 수정</h1>
    <form:form id="modifyBoardForm" modelAttribute="modifyBoardRequest" action="/boards/modify/${boardId}" method="post">
      <div style="margin-bottom: 4vh">
        <label for="title" class="form-label">제목</label>
        <form:input path="title" id="title" cssClass="form-control" placeholder="제목을 입력하세요." />
      </div>
      
      <div style="margin-bottom: 4vh">
        <label for="nickname" class="form-label">이름</label>
        <form:input path="nickname" id="nickname" cssClass="form-control" placeholder="작성자를 입력하세요." />
      </div>
      
      <div style="margin-bottom: 4vh">
        <label for="content" class="form-label">내용</label>
        <form:textarea path="content" id="content" cssClass="form-control" rows="7" placeholder="내용을 입력하세요." />
      </div>
      
      <span>
        <button type="submit" class="btn btn-primary btn-sm">수정</button> 
      </span>
      <span>
        <button type="button" class="btn btn-secondary btn-sm" onclick="location.href='/boards'">목록</button> 
      </span>
    </form:form>
  </main>
    <script>
    document.getElementById('modifyBoardForm').addEventListener('submit', function(event) {
      const title = document.getElementById('title').value.trim();
      const nickname = document.getElementById('nickname').value.trim();
      const content = document.getElementById('content').value.trim();

      if (title === "") {
        alert("제목을 입력해주세요.");
        document.getElementById('title').focus();
        event.preventDefault(); // 폼 전송 막기
        return false;
      }

      if (nickname === "") {
          alert("작성자 입력해주세요.");
          document.getElementById('nickname').focus();
          event.preventDefault(); // 폼 전송 막기
          return false;
        }

      if (content === "") {
        alert("내용을 입력해주세요.");
        document.getElementById('content').focus();
        event.preventDefault(); // 폼 전송 막기
        return false;
      }
    });
  </script>
</body>
</html>