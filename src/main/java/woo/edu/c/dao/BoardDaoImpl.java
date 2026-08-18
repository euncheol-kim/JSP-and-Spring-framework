package woo.edu.c.dao;

import java.util.Date;
import java.util.List;
import java.util.Map;

import javax.inject.Inject;

import org.apache.ibatis.session.SqlSession;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Repository;

import woo.edu.c.controller.HomeController;
import woo.edu.c.vo.BoardVo;
import woo.edu.c.vo.testVo;

@Repository
public class BoardDaoImpl implements BoardDao {
	private static final Logger logger = LoggerFactory.getLogger(HomeController.class);
	
	private static String namespace = "boardMapper";
	@Inject private SqlSession sql;

	// find
	@Override
	public List<BoardVo> findBoardSummaryList() {
		return sql.selectList(namespace + ".findBoardSummaryList");
	}

	@Override
	public BoardVo findBoardDetailById(Long id) {
		return sql.selectOne(namespace + ".findBoardDetailById", id);
	}
	
	// create
	@Override
	public BoardVo createBoard(String title, String nickname, String content) {
		BoardVo boardVo = new BoardVo(title, nickname, content);
		sql.insert(namespace + ".createBoard", boardVo);
		
		return boardVo;
	}
	
	// modify
	public BoardVo modifyBoard(Long id, String title, String nickname, String content) {
		BoardVo boardVo = sql.selectOne(namespace + ".findBoardDetailById", id); 
		
		boardVo.setTitle(title);
		boardVo.setNickname(nickname);
		boardVo.setContent(content);
		boardVo.setUpdatedAt(new Date());
		
		sql.update(namespace + ".modifyBoard", boardVo);
		
		return boardVo;
	}

	// delete
	@Override
	public void softDeleteBoardById(Long id) {
		sql.delete(namespace + ".softDeleteBoardById", id);
	}
	
	@Override
	public void softDeleteBoardsByIds(List<Long> ids) {
		sql.delete(namespace + ".softDeleteBoardsByIds", ids);
	}
	
	
}
