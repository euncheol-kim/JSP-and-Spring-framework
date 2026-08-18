<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<h1> TEST2 - 구구단 </h1>
<div class="gugu-wrapper">
  <select id="danSelect">
    <option value="">선택</option>
  </select>
  
  <button id="calcBtn" type="button">계산</button>
</div>

<div id="resultArea" class="result-area"></div>

<script>
  document.addEventListener('DOMContentLoaded', () => {
    // element object
    const elements = {
      danSelect: document.querySelector("#danSelect"),
      calcBtn: document.querySelector("#calcBtn"), 
      resultArea: document.querySelector("#resultArea") 
    };

    //  Init dan options
    const initDanOptions = () => {
      const fragment = document.createDocumentFragment();
      for (let i = 1; i <= 9; i++) {
        const option = document.createElement('option');
        option.value = i;
        option.textContent = i + '단'; 
        fragment.appendChild(option);
      }
      
      elements.danSelect.appendChild(fragment);
    };

    // Callback
    const renderGugudan = (dan) => {
      const list = document.createElement('div');
    
      const fragment = document.createDocumentFragment();

      // 구구단 계산과 자식 요소의 추가
      for (let i = 1; i <= 9; i++) {
        const listItem = document.createElement('div');
        listItem.textContent = dan + 'x' + i + '=' + (dan * i); 
        fragment.appendChild(listItem);
      }
      list.appendChild(fragment);
    
      elements.resultArea.replaceChildren(list);
    };

    // Event
    elements.calcBtn.addEventListener('click', () => {
      const selectedDan = parseInt(elements.danSelect.value, 10);

      // 결과 태그에 빈공간 처리
      if (Number.isNaN(selectedDan)) {
        elements.resultArea.replaceChildren(); 
        return;
      }
      
      renderGugudan(selectedDan);
    });
    
    initDanOptions();
  });
</script>