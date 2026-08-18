package woo.edu.c.vo;


import java.time.Instant;
import java.time.LocalDateTime;
import java.util.Date;

public class BoardVo {
	private Long id;
	private String title;
	private String nickname;
	private String content;
	private Boolean isDeleted;
	private Date isDeletedAt;
	private Date createdAt;
	private Date updatedAt;
	
	private BoardVo() {}
	
	public BoardVo(String title, String nickname, String content) {
		this.title = title;
		this.nickname = nickname;
		this.content = content;
		this.createdAt = new Date();
		this.updatedAt = new Date();
	}
	
	// GETTER
	public Long getId() {
		return this.id;
	}
	
	public String getTitle() {
		return this.title;
	}
	
	public String getNickname() {
		return this.nickname;
	}
	
	public String getContent() {
		return this.content;
	}
	
	public boolean isDeleted() {
		return this.isDeleted;
	}
	
	public Date isDeletedAt() {
		return this.isDeletedAt;
	}
	
	public Date getCreatedAt() {
		return this.createdAt;
	}
	
	public Date getUpdatedAt() {
		return this.updatedAt;
	}
	
	// SETTER
	public void setId(Long id) {
		this.id = id;
	}
	
	public void setTitle(String title) {
		this.title = title;
	}
	
	public void setNickname(String nickname) {
		this.nickname = nickname;
	}
	
	public void setContent(String content) {
		this.content = content;
	}
	
	public void setUpdatedAt(Date updatedAt) {
		this.updatedAt = updatedAt;
	}
	
	public void setDeleted(Boolean isDeleted) {
		this.isDeleted = isDeleted;
	}
	
	public void setDeletedAt(Date isDeletedAt) {
		this.isDeletedAt = isDeletedAt;
	}

}
