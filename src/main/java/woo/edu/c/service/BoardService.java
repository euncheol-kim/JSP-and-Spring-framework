package woo.edu.c.service;

import java.util.List;

import woo.edu.c.vo.BoardVo;

public interface BoardService {
	// find
	List<BoardVo> findBoardSummaryList();
	BoardVo findBoardDetailById(Long id);
	
	// create
	BoardVo createBoard(String titlte, String nickname, String content);
	
	// modify
	BoardVo modifyBoard(Long id, String title, String nickname, String content);
	
	// delete
	void softDeleteBoardById(Long id);
	void softDeleteBoardsByIds(List<Long> ids);


}
