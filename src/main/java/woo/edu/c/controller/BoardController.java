package woo.edu.c.controller;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

import javax.inject.Inject;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import woo.edu.c.service.BoardService;
import woo.edu.c.vo.BoardVo;
import woo.edu.c.vo.testVo;

@Controller
public class BoardController {
	
	@Inject
	private BoardService boardService;
	
	// GET
	@RequestMapping(value = "/boards", method = RequestMethod.GET)
	public String getBoardList(Model model) {
		List<BoardVo> boardList = boardService.findBoardSummaryList();
		model.addAttribute("boardList", boardList);
		
		return "/boards/BoardListPage";
	}
	
	@RequestMapping(value = "/boards/{id}", method = RequestMethod.GET)
	public String getBoardDetail(
			Model model, 
			@PathVariable(name = "id") String id) 
	{
		Long numId = Long.parseLong(id);
		BoardVo boardVo = boardService.findBoardDetailById(numId);
		model.addAttribute("board", boardVo);
		
		return "/boards/BoardDetailPage";
	}
	
	@RequestMapping(value = "/boards/modify/{id}", method = RequestMethod.GET)
	public String getBoardForm(
			Model model, 
			@PathVariable(name = "id") String id) 
	{
		Long numId = Long.parseLong(id);
		BoardVo boardVo = boardService.findBoardDetailById(numId);
		
		ModifyBoardRequest request = new ModifyBoardRequest();
        request.setTitle(boardVo.getTitle());
        request.setNickname(boardVo.getNickname());
        request.setContent(boardVo.getContent());
        
        model.addAttribute("modifyBoardRequest", request);
		model.addAttribute("boardId", numId);
		
		return "/boards/BoardModifyPage";
	}
	
	// POST
	@RequestMapping(value = "/boards/create", method = RequestMethod.GET)
	public String getCreateBoard(Model model) {
		model.addAttribute("createBoardRequest", new CreateBoardRequest());
		return "/boards/BoardCreatePage";
	}
	
	// POST
	// redirect to "boards/{id:Long}"
	@RequestMapping(value = "/boards/create", method = RequestMethod.POST)
	public String createBoard(@ModelAttribute("createBoardRequest") CreateBoardRequest boardRequest) {
		// [1] dto validate: Null & Whitespace("")
		Map<String, String> errors = CreateBoardRequest.validate(
				boardRequest.getTitle(), 
				boardRequest.getNickname(), 
				boardRequest.getContent()
			);

		BoardVo boardVo = boardService.createBoard(
				boardRequest.getTitle(), 
				boardRequest.getNickname(), 
				boardRequest.getContent()
			);
		
		return "redirect:/boards/" + boardVo.getId();
	}
	
	// redirect to "boards/{id:Long}"
	@RequestMapping(value = "/boards/modify/{id}", method = RequestMethod.POST)
	public String modifyBoard(
			@ModelAttribute("modifyBoardRequest") ModifyBoardRequest boardRequest,
			@PathVariable(name = "id") String id) 
	{
		Long numId = Long.parseLong(id);
		BoardVo boardVo = boardService.modifyBoard(
				numId,
				boardRequest.getTitle(), 
				boardRequest.getNickname(), 
				boardRequest.getContent()
			);
		
		
		
		return "redirect:/boards/" + numId;
	}
	
	// (SOFT) DELETE
	@RequestMapping(value = "/boards/delete/{id}", method = RequestMethod.DELETE)
	public String deleteBoard(@PathVariable(name = "id") String id) {
		Long numId = Long.parseLong(id);
		boardService.softDeleteBoardById(numId);
		return "redirect:/boards";
	}

		
}




