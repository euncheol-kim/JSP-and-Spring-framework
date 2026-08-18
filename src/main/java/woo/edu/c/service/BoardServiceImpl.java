package woo.edu.c.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import woo.edu.c.controller.HomeController;
import woo.edu.c.dao.BoardDao;
import woo.edu.c.vo.BoardVo;

@Service
public class BoardServiceImpl implements BoardService{
	private static final Logger logger = LoggerFactory.getLogger(HomeController.class);
	
	@Resource
	private BoardDao boardDao;

	// find
	@Override
	public List<BoardVo> findBoardSummaryList() {
		return boardDao.findBoardSummaryList();
	}

	@Override
	public BoardVo findBoardDetailById(Long id) {
		return boardDao.findBoardDetailById(id);
	}

	// create
	@Override
	public BoardVo createBoard(String title, String nickname, String content) {
		return boardDao.createBoard(title, nickname, content);
	}
	
	// modify
	@Override
	public BoardVo modifyBoard(Long id, String title, String nickname, String content) {
		return boardDao.modifyBoard(id, title, nickname, content);
	}

	
	// delete
	@Override
	public void softDeleteBoardById(Long id) {
		boardDao.softDeleteBoardById(id);
	}
	
	@Override
	public void softDeleteBoardsByIds(List<Long> ids) {
		boardDao.softDeleteBoardsByIds(ids);
	}
}
