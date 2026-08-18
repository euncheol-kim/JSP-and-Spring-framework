package woo.edu.c.dao;

import java.util.List;
import java.util.Map;

import woo.edu.c.vo.BoardVo;
import woo.edu.c.vo.testVo;

public interface BoardDao {
	// find
	List<BoardVo> findBoardSummaryList();
	BoardVo findBoardDetailById(Long id);
	
	// create
	BoardVo createBoard(String title, String nickname, String content);
	
	// modify
	BoardVo modifyBoard(Long id, String title, String nickname, String content);
	
	// delete
	void softDeleteBoardById(Long id);
	void softDeleteBoardsByIds(List<Long> ids);

}
