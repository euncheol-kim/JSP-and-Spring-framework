<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<ul class="nav nav-tabs">
	<li role="presentation" class="home"><a href="/">Home</a></li>
    <li role="presentation" class="dropdown">
      <a class="dropdown-toggle" type="button" id="boardDropdown" data-toggle="dropdown" aria-haspopup="true" aria-expanded="true">
                  게시판
        <span class="caret"></span>
      </a>
      <ul class="dropdown-menu" aria-labelledby="boardDropdown">
        <li><a href="/boards">게시판 목록</a></li>
        <li><a href="/async/boards">게시판 목록 Ajax</a></li>
      </ul>
  </li>
  <li role="presentation" class="calculator"><a href="#">계산기</a></li>
  <li role="presentation" class="js-test"><a href="/test">test</a></li>
</ul>

<script>
$(document).ready(function() {
	console.log("[네비게이션바] 적용 jsp");
	let loc = location.pathname.split("/")[1];
    console.log(loc);

    switch (loc) {
      case "":
  	     $(".home").addClass("active");
          break;
      case "boards":
    	  $(".boards").addClass("active");
          break;
      case "calculator":
    	  $(".calculator").addClass("active");
          break;
      case "js-test":
    	  $(".js-test").addClass("active");
      default: 
          console.log("여기오니?");
          break;
    }
});
</script>