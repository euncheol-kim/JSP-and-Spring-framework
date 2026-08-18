package woo.edu.c.controller;

import java.util.HashMap;
import java.util.Map;

import org.springframework.stereotype.Component;

public class CreateBoardRequest {
	String title;
	String nickname;
	String content;
	
	public CreateBoardRequest() {}
	
	public CreateBoardRequest(String title, String nickname, String content) {
		this.title = title;
		this.nickname = nickname;
		this.content = content;
	}
	
	// SETTER
	public void setTitle(String title) {
		this.title = title;
	}
	
	public void setNickname(String nickname) {
		this.nickname = nickname;
	}
	
	public void setContent(String content) {
		this.content = content;
	}
	
	// GETTER
	public String getTitle() {
		return this.title;
	}
	
	public String getNickname() {
		return this.nickname;
	}
	
	public String getContent() {
		return this.content;
	}
	
	public static Map<String, String> validate(String title, String nickname, String content) {
		// JDK8 은 HasMap의 제네릭 타입 명시 해줘야하나보다.
		Map<String, String> errors = new HashMap<String, String>();
		
		if(title == null || title.isEmpty()) {
			errors.put("title", "제목이 입력되지 않았거나 공백값입니다.");
		}
		
		
		if(nickname == null || nickname.isEmpty()) {
			errors.put("nickname", "작성자(닉네임)이 입력되지 않았거나 공백값입니다.");
		}
		
		
		if(content == null || content.isEmpty()) {
			errors.put("content", "본문 내용이 입력되지 않았거나 공백값입니다.");
		}
		
		return errors;
	}
}
