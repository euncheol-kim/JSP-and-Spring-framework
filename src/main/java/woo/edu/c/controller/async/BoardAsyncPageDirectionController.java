package woo.edu.c.controller.async;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

@Controller
@RequestMapping("/async")
public class BoardAsyncPageDirectionController {
	
	@RequestMapping(value = "/boards", method = RequestMethod.GET)
	public String getBoardListAsyncPage() {
		return "/boards/async/BoardListAsyncPage";
	}

}
