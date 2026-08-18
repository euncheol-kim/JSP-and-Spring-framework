<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<table class="table table-striped">
  <thead>
    <tr>
      <th scope="col"> 번호 </th>
      <th scope="col"> 제목 </th>
      <th scope="col"> 작성자 </th>
      <th scope="col"> 날짜 </th>
    </tr>
  </thead>

  <tbody>
    <c:forEach var="board" items="${boardList}" varStatus="status">
      <tr>
        <td class="col-auto"> ${board.id} </td>
        <td class="col-auto me-auto"> <a href="/boards/${board.id}">${board.title}</a> </td>
        <td class="col-auto"> ${board.nickname} </td>
        <td class="col-auto"> <fmt:formatDate value="${board.createdAt}" pattern="yyyy-MM-dd HH:mm:ss" /> </td>
      </tr>
      </c:forEach>
  </tbody>
</table>