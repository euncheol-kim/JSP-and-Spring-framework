<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 글쓰기 토글 버튼 -->
<button type="button" id="toggleButton" class="btn btn-success btn-sm mb-3"> 글쓰기 </button>

<!-- 
  1. style="display: none;" 대신 Bootstrap의 d-none 클래스 사용
  2. cssClass -> class 로 변경하여 Bootstrap 스타일이 정상 적용되도록 수정
  3. path -> name 으로 변경하여 서버로 데이터가 잘 넘어가도록 수정
-->
<form id="createBoardAsyncForm" action="/async/json/boards/create" method="post" class="d-none border p-4 rounded bg-light">
  <!-- 제목 -->
  <div class="mb-3">
    <label for="title" class="form-label">제목</label>
    <input type="text" name="title" id="title" class="form-control" placeholder="제목을 입력하세요." />
  </div>
  
  <!-- 작성자 -->
  <div class="mb-3">
    <label for="nickname" class="form-label">이름</label>
    <input type="text" name="nickname" id="nickname" class="form-control" placeholder="작성자를 입력하세요." />
  </div>
  
  <!-- 내용 -->
  <div class="mb-3">
    <label for="content" class="form-label">내용</label>
    <textarea name="content" id="content" class="form-control" rows="7" placeholder="내용을 입력하세요."></textarea>
  </div>
  
  <!-- 버튼 -->
  <div class="d-flex justify-content-end">
    <button type="submit" class="btn btn-info btn-sm"> 작성 </button> 
  </div>
</form>

<script>
  // 1. Event
  // [1-1] DOMContentLoaded
  document.addEventListener('DOMContentLoaded', () => {
  	  const toggleButton = document.querySelector("#toggleButton");
  	  const formElement = document.querySelector("#createBoardAsyncForm");
      
      // Goal: "글쓰기" 버튼 토글
  	  if (toggleButton && formElement) {
        // (1) 토글 이벤트 리스너
  	    toggleButton.addEventListener('click', () => {
            // 폼 클래스 d-none 속성 토글
            formElement.classList.toggle('d-none');

            // 폼 내부 요소 리셋
  	        if (formElement.classList.contains('d-none')) {
               formElement.reset();
            }
  
            const detailContainer = document.querySelector("#boardDetailContainer");
            // 게시글 상세 없애기
            if (detailContainer && detailContainer.innerHTML.trim() !== '') {
                detailContainer.innerHTML = '';
                
            // 전역 상태(State) 변수 초기화
            if (typeof currentOpenBoardId !== 'undefined') {
                currentOpenBoardId = null;
            }
          } 
        });
      }
  
      // [1-2] Create the board
      if (formElement) {
         formElement.addEventListener('submit', async (e) => {
    	       e.preventDefault();
    
    	       // form 내부의 input 데이터 추출 및 객체 형태로 변환
    	       const formData = new FormData(formElement);
    	       const requestData = Object.fromEntries(formData.entries());
    
             // 사용자 빈칸 입력시 조건 처리
    	       if (requestData.title.trim() === "") {
    	           alert("제목을 입력해주세요.");
                   return;
               } else if (requestData.nickname.trim() === "") {
                   alert("작성자를 입력해주세요.");
                   return;
               } else if (requestData.content.trim() === "") {
                   alert("본문을 입력해주세요.");
                   return;
               }
    
    	       /*          
    	          //  fetch 게시글 생성 요청
    	          const response = await fetch(formElement.action, {
    	              method: 'POST',
    	              headers: {
    	                'Content-Type': 'application/json',       // 서버에 JSON 형식으로 데이터를 보냄을 명시
    	              },
    	              body: JSON.stringify(requestData)
    	            })
    	            .then(response => {
    	          	  const formElement = document.querySelector("#createBoardAsyncForm");
    
    	          	  formElement.classList.toggle('d-none');      // 게시글 작성 폼 숨김
    	          	  formElement.reset();                         // 게시글 작성 내용 리셋
    	          	  loadBoardList();                             // 게시글 리스트 재요청
    	            })
    	            .catch(error => console.log("게시글 생성시 서버 오류", error.message));
    	          });
    	      */
    
               $.ajax({
                   url: formElement.action,
                   type: 'POST',
                   data: JSON.stringify(requestData),
                   contentType: 'application/json; charset=utf-8',
                   dataType: 'json',
                   success: () => {
                   	  const formElement = document.querySelector("#createBoardAsyncForm");
    
                  	  formElement.classList.toggle('d-none');      // 게시글 작성 폼 숨김
                  	  formElement.reset();                         // 게시글 작성 내용 리셋
                  	  loadBoardList();                             // 게시글 리스트 재요청
                   },
                   error: (error) => {
                	   console.log("게시글 생성시 서버 오류", error.message);
                   }
               });
              })
      }
  });
</script>