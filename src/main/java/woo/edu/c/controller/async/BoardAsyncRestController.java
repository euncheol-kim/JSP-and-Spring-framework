package woo.edu.c.controller.async;

import java.util.ArrayList;
import java.util.List;

import javax.inject.Inject;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RestController;

import woo.edu.c.controller.BoardDetailResponse;
import woo.edu.c.controller.BoardIdResponse;
import woo.edu.c.controller.BoardSummaryResponse;
import woo.edu.c.controller.CreateBoardRequest;
import woo.edu.c.controller.DeleteBoardListRequest;
import woo.edu.c.service.BoardService;
import woo.edu.c.vo.BoardVo;

@RestController
@RequestMapping("/async/json/boards")
public class BoardAsyncRestController {
	@Inject
	BoardService boardService;
	
	// GET
	@RequestMapping(method = RequestMethod.GET)
	public ResponseEntity<List<BoardSummaryResponse>> getBoardList() {
		List<BoardVo> boardVoList = boardService.findBoardSummaryList();
		
		List<BoardSummaryResponse> response = new ArrayList<BoardSummaryResponse>();
		
		for(BoardVo vo : boardVoList) {
			BoardSummaryResponse item =  BoardSummaryResponse.of(vo.getId(), vo.getTitle(), vo.getNickname(), vo.getCreatedAt());
			response.add(item);
		}
		
		return ResponseEntity
				.status(HttpStatus.OK)
				.body(response);
	}
	
	@RequestMapping(value = "/{id}", method = RequestMethod.GET)
	public ResponseEntity<BoardDetailResponse> getBoardDetail(@PathVariable(name = "id") Long id) {
		BoardVo boardVo = boardService.findBoardDetailById(id);
		
		
		return ResponseEntity
				.status(HttpStatus.OK)
				.body(
						BoardDetailResponse.of(
								boardVo.getId(), 
								boardVo.getTitle(), 
								boardVo.getNickname(), 
								boardVo.getContent()
				));
	}
	
	// POST
	@RequestMapping(value ="/create", method = RequestMethod.POST)
	public ResponseEntity<BoardIdResponse> createBoard(@RequestBody CreateBoardRequest boardRequest) {
		BoardVo boardVo = boardService.createBoard(boardRequest.getTitle(), boardRequest.getNickname(), boardRequest.getContent());
		
		return ResponseEntity
				.status(HttpStatus.CREATED)
				.body(BoardIdResponse.of(boardVo.getId()));
	}
	
	
	// DELETE
	@RequestMapping(value = "/{id}", method = RequestMethod.DELETE)
	public ResponseEntity<Void> deleteBoard(@PathVariable(name = "id") String id) {
		Long numId = Long.parseLong(id);
		boardService.softDeleteBoardById(numId);
		
		return ResponseEntity.status(HttpStatus.NO_CONTENT).build();
	}
	
	@RequestMapping(method = RequestMethod.DELETE)
	public ResponseEntity<Void> deleteBoardList(@RequestBody DeleteBoardListRequest request) {
		boardService.softDeleteBoardsByIds(request.getIds());
		return ResponseEntity.status(HttpStatus.NO_CONTENT).build();
	}
}
