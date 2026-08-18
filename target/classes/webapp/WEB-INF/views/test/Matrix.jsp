<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<h1> TEST6 </h1>

<div class="matrix-wrapper">
  <!-- input & button -->
  <div style="display: flex; align-items: center; gap: 5px;">
    <input id="matrixInput" type="text" style="width: 50px; height: 19px;">
    <button id= "matrixButton" type="button">선택</button>
  </div>
  
  <!-- Matrix -->
  <div id="matrixDiv"></div>
</div>

<script>
  document.addEventListener("DOMContentLoaded", () => {
    // element object
    const elements = {
	  matrixInput: document.querySelector("#matrixInput"),
	  matrixButton: document.querySelector("#matrixButton"),
      matrixDiv: document.querySelector("#matrixDiv"),
    }

    // Callback
    const createMatrix = (numInput) => {
      if (!numInput || numInput <= 0) {
        elements.matrixDiv.innerHTML = '';
        return;
      }

      const fragment = document.createDocumentFragment();
      const table = document.createElement('table');
      table.classList.add('table', 'table-bordered'); // 가운데 정렬 추가
      table.style.width = "150px"; // 괄호 너비만 깔끔하게 주입

      const totalCells = Math.ceil(numInput / 4) * 4; 
      
      let bodyTr = null;

      for (let i = 1; i <= totalCells; i++) {
        
        if ((i - 1) % 4 === 0) {
          bodyTr = document.createElement('tr');
          table.appendChild(bodyTr);
        }

        const bodyTd = document.createElement('td');

        bodyTd.style.border = "1.2px solid #dee2e6";

        if (i <= numInput) {
          bodyTd.textContent = i;
        } else {
          bodyTd.textContent = 'x';
        }

        bodyTr.appendChild(bodyTd);
      }

      fragment.appendChild(table);
      elements.matrixDiv.innerHTML = '';
      elements.matrixDiv.appendChild(fragment);
    };

    // Event
    elements.matrixButton.addEventListener('click', () => {
        const numInput = parseInt(elements.matrixInput.value)
        createMatrix(numInput);
    })
  });
</script>