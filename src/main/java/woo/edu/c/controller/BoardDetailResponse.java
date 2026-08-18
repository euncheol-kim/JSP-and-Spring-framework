package woo.edu.c.controller;

public class BoardDetailResponse {
	private Long id;
	private String title;
	private String nickname;
	private String content;

	private BoardDetailResponse() {}
	
	public static BoardDetailResponse of(Long id, String title, String nickname, String content) {
		BoardDetailResponse response = new BoardDetailResponse();
		
		response.setId(id);
		response.setTitle(title);
		response.setNickname(nickname);
		response.setContent(content);
		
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
	private void setContent(String content) {
		this.content = content;
	}
}
