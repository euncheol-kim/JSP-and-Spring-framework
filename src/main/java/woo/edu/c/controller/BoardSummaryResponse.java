package woo.edu.c.controller;

import java.util.Date;

public class BoardSummaryResponse {
	private Long id;
	private String title;
	private String nickname;
	private Date createdAt;
	
	private BoardSummaryResponse() {};
	
	public static BoardSummaryResponse of(Long id, String title, String nickname, Date createdAt) {
		BoardSummaryResponse response = new BoardSummaryResponse();
		
		response.setId(id);
		response.setNickname(nickname);
		response.setTitle(title);
		response.setCreatedAt(createdAt);
		
		return response;
	}
	
	private void setId(Long id) {
		this.id = id;
	}
	
	private void setTitle(String title) {
		this.title = title;
	}
	private void setNickname(String nickname) {
		this.nickname = nickname;
	}
	private void setCreatedAt(Date createdAt) {
		this.createdAt = createdAt;
	}
}
