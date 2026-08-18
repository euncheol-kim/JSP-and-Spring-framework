<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<h1> TEST4 - 색상변경 </h1> <!-- 오타 수정 -->
<div class="color-change-wrapper">
  <ul id="itemOption" style="list-style: none; padding-left: 0"></ul>
</div>

<span> 
  <select name="itemSelect" id="itemSelect">
    <option value=""> 선택 </option>
  </select>

  <select id="itemColorSelect">
    <option value=""> 선택 </option>
  </select>
</span>

<button type="button" id="changeBtn">변경</button>

<script>
//DOMContentLoaded
document.addEventListener('DOMContentLoaded', () => {
  const elements = {
    itemOption: document.querySelector("#itemOption"),
    itemSelect: document.querySelector("#itemSelect"),
    itemColorSelect: document.querySelector("#itemColorSelect"),
    changeBtn: document.querySelector("#changeBtn") 
  };
      
  const itemOptions = {
    first: "첫 번째",
    second: "두 번째", 
    third: "세 번째", 
    fourth: "네 번째"
  };

  const itemColorOptions = {
    red: "빨강",
    blue: "파랑",
    yellow: "노랑",
    green: "초록"
  };

  // Init Options
  const init = () => {
    const itemOptionFragment = document.createDocumentFragment();
    const itemSelectFragment = document.createDocumentFragment();
    const itemColorFragment = document.createDocumentFragment();

    // init(1/2): 대상 옵션 생성
    for(const [atrId, textContent] of Object.entries(itemOptions)) {
      const itemOption = document.createElement('li');
      const itemSelectOption = document.createElement('option');

      // itemOption => UI 노출
      itemOption.id = atrId;                            // 속성 id 값 할당
      itemOption.textContent = textContent;             // 태그 본문 요소 할당
      itemOptionFragment.appendChild(itemOption);       // itemOptionFragment에 element 추가

      // itemSelectOption => 선택 옵션
      itemSelectOption.value = atrId;                    // 속성 value 값 할당
      itemSelectOption.textContent = textContent;        // 태그 본문 요소 할당
      itemSelectFragment.appendChild(itemSelectOption);  // itemSelectFragment에 element 추가
    }
    
    // init(2/2): 색상 옵션 생성
    for(const [atrId, textContent] of Object.entries(itemColorOptions)) {
      const itemColorOption = document.createElement('option');

      itemColorOption.value = atrId;                     // 속성 value 값 할당
      itemColorOption.textContent = textContent;         // 태그 본문 요소 할당
      itemColorFragment.appendChild(itemColorOption);    // itemColorFragment에 element 추가
    }

    elements.itemOption.appendChild(itemOptionFragment);
    elements.itemSelect.appendChild(itemSelectFragment);
    elements.itemColorSelect.appendChild(itemColorFragment);
  };

  // Event
  // (1) 버튼 클릭 이벤트
  elements.changeBtn.addEventListener('click', () => {
    const targetId = elements.itemSelect.value;
    const targetColor = elements.itemColorSelect.value;

    if (!targetColor) {
      alert('변경할 색상을 선택해주세요.');
      return;
    }

    const targetItems = elements.itemOption.querySelectorAll('li');
    targetItems.forEach(li => {
      li.style.color = '';
    });

    
    const targetElement = document.getElementById(targetId);
    if (targetElement) {
      targetElement.style.color = targetColor;
    }
  });

  init(); // init() 함수 호출
});
</script>