<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<table id = "boardList" class="table table-striped"> </table>

<script>
    // 1. Event
    // [1-1] DOMContentLoaded
    document.addEventListener('DOMContentLoaded', () => {
        loadBoardList();

        // [추가] 전체 선택 및 체크박스 상태 동기화 이벤트
        document.querySelector("#boardList").addEventListener('change', (event) => {
            const target = event.target;

            if (target.id === 'selectAll') {
                const isChecked = target.checked;
                document.querySelectorAll('.board-checkbox').forEach(cb => {
                    cb.checked = isChecked;
                });
            } else if (target.classList.contains('board-checkbox')) {
                const allCheckboxes = document.querySelectorAll('.board-checkbox');
                const checkedBoxes = document.querySelectorAll('.board-checkbox:checked');
                const selectAll = document.querySelector('#selectAll');
                
                if (selectAll) {
                    selectAll.checked = (allCheckboxes.length === checkedBoxes.length);
                }
            }
        });
    });
  
    // [1-2] Load the board detail on the current page.
    document.querySelector("#boardList").addEventListener('click', (event) => {
  	    const detailBtn = event.target.closest('.board-detail-btn');
  	    if (!detailBtn) return; 
  
  	    const boardId = detailBtn.dataset.id; 
  	    loadBoardDetail(boardId);
    });
  
    // 2. Handler
    // [2-1] Delete the board
    const deleteBoard = async (boardId) => {
        if (!confirm("정말 삭제하시겠습니까?")) {
            return;
        }
        
        $.ajax({
            url: `/async/json/boards/\${boardId}`,
            type: "DELETE",
            contentType: 'charset=utf-8',
          	success: (data) => {
                loadBoardList();
            },
            error: (error) => {
                console.error("오류 발생:", error);
                alert("게시글 삭제 중 문제가 발생했습니다.");
            }
        }) 
    };

    // [2-2] Delete the boards (선택 삭제)
    const deleteSelectedBoards = () => {
        const checkedBoxes = document.querySelectorAll('.board-checkbox:checked');
        const boardIds = Array.from(checkedBoxes).map(cb => parseInt(cb.value, 10));
        const sortedBoardIds = boardIds.sort((a, b) => b - a);

        if (boardIds.length === 0) {
            alert("삭제할 대상을 체크하여 주십시오.");
            return;
        }

        if (!confirm(`\${sortedBoardIds.join(', ')}`)) {
            return;
        }

        $.ajax({
            url: `/async/json/boards`,
            type: "DELETE",
            contentType: "application/json; charset=utf-8",
            data: JSON.stringify({ ids: boardIds }),
            success: () => {
                alert("선택한 게시글이 삭제되었습니다.");
                loadBoardList(); // 삭제 후 목록 갱신
            },
            error: (error) => {
                console.error("다중 삭제 오류:", error);
                alert("게시글 삭제 중 문제가 발생했습니다.");
            }
        });
    };

    // 2. Callback
    // [2-1] Load the board detail
    const loadBoardDetail = async (boardId) => {
        const container = document.querySelector("#boardDetailContainer");
        
        // 글쓰기 폼 요소를 찾기
        const formElement = document.querySelector("#createBoardAsyncForm");
  
        // 토글 로직: 방금 클릭한 게시글이 이미 열려있는 게시글이라면 화면을 닫고 종료
        if (currentOpenBoardId === boardId) {
            container.innerHTML = '';  // 컨테이너 비우기
            currentOpenBoardId = null; // 상태 초기화
            return;
        }
    
        // 다른 UI 동기화: 새로운 상세 글을 열 때, 글쓰기 폼이 열려있다면 닫고 초기화
        if (formElement && !formElement.classList.contains('d-none')) {
            formElement.classList.add('d-none');
            formElement.reset();
        }

        const response = $.ajax({
            url: `/async/json/boards/\${boardId}`,
            method: "GET",
            contentType: "application/json; charset=utf-8",
            dataType: 'json',
            success: (boardDetail) => {
                // 컨테이너 내부에 상세 게시판 내용 렌더링
                container.innerHTML = `
                    <br>
                    <main id="boardDetail">
                      <div style="margin-bottom: 4vh"> <b>번호</b> \${boardDetail.id} </div>
                      <div style="margin-bottom: 4vh"> <b>제목</b> \${boardDetail.title} </div>
                      <div style="margin-bottom: 4vh"> <b>작성자</b> \${boardDetail.nickname} </div>
                      <div class="text-end" style="white-space: pre-wrap; word-break: break-all;">
                        <b> 내용 </b> <br> \${boardDetail.content}
                      </div>
                      
                      <button type="button" class="btn-primary btn-sm" id="closeDetailBtn"> 닫기 </button>
                    </main>
                `;

                // 상태 업데이트: 새로운 게시글이 열렸음을 기록
                currentOpenBoardId = boardId;

                // 생성된 '닫기' 버튼에 이벤트 리스너 등록
                document.querySelector("#closeDetailBtn").addEventListener('click', () => {
                  container.innerHTML = '';
                  currentOpenBoardId = null;
                }); 
            },
            error: (error) => {
                console.log("게시글 상세 조회시 서버 오류", error.message);
            }
        });
    };
  
    // [2-1] Load the board list
    const loadBoardList = async () => {
        const root = document.querySelector("#boardList");
    
        if (!root) {
          console.error("'#boardList' 요소를 찾을 수 없습니다.");
          return;
        }

         boardList = $.ajax({
            url: "http://localhost:8080/async/json/boards",
            contentType: 'application/json, charset=utf-8',
            dataType: 'json',
            success: (boardList => {
                // 서버 응답 데이터 시간 변환
                for(let key in boardList) {
              	const d = new Date(boardList[key].createdAt);
              
                	const year = d.getFullYear();
                	const month = String(d.getMonth() + 1).padStart(2, '0');          // pad처리: 앞 자리가 비어 있다면 0, 월은 0부터 시작하므로 +1
                	const day = String(d.getDate()).padStart(2, '0');                 // pad처리: 앞 자리가 비어 있다면 0
                	const hours = String(d.getHours()).padStart(2, '0');              // pad처리: 앞 자리가 비어 있다면 0
                	const minutes = String(d.getMinutes()).padStart(2, '0');          // pad처리: 앞 자리가 비어 있다면 0
                    const seconds = String(d.getSeconds());
                
                	const formattedStr = `\${year}-\${month}-\${day} \${hours}:\${minutes}:\${seconds}`;       // 예시 결과 형태: 2026-08-13 09:52
                	boardList[key].createdAt = formattedStr;
                }

                root.innerHTML = `
                    <thead>
                      <tr>
                        <th scope="col"> 
                          <input type="checkbox" id="selectAll" /> 전체선택 
                        </th>
                        <th scope="col"> 번호 </th>
                        <th scope="col"> 제목 </th>
                        <th scope="col"> 작성자 </th>
                        <th scope="col"> 날짜 </th>
                      </tr>
                    </thead>
                    <tbody>
                       <tr>
                        <!-- 체크박스 열이 추가되었으므로 레이아웃 유지를 위해 colspan을 5로 변경 -->
                        <td colspan='5' class="col-auto">
                          <button type="button" class="btn-danger btn-sm" onclick="deleteSelectedBoards()"> 선택삭제 </button>
                        </td>
                      </tr>
                      \${ boardList.map(board => `
                              <tr>
                                <td> <input type="checkbox" class="board-checkbox" value="\${board.id}"/> </td>
                                <td class="col-auto">\${board.id}</td>
                                <td class="col-auto me-auto">
                                  <button type="button" class="board-detail-btn" data-id="\${board.id}" style="border: none; background-color: transparent; color: #1A73E8;"> \${board.title} </button>
                                </td>
                                <td class="col-auto">\${board.nickname}</td>
                                <td class="col-auto">
                                  \${board.createdAt}
                                  <button type="button" class="btn-danger btn-sm" onclick="deleteBoard(\${board.id})"> 삭제 </button>
                               </td>
                              </tr>
                          `).join('')
                      }
                    </tbody>
                  `;
            }),
            error: (error) => {
                console.error("게시판 서버 데이터를 가져오지 못했습니다.", error.message);
            }
        });
    };
</script>