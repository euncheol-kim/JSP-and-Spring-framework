package woo.edu.c.controller;

public class BoardIdResponse {
	private Long id;
	
	private BoardIdResponse() {};
	
	public static BoardIdResponse of(Long id) {
		BoardIdResponse response = new BoardIdResponse();
		
		response.setId(id);
		
		return response;
	}
	
	private void setId(Long id) {
		this.id = id;
	}
}
