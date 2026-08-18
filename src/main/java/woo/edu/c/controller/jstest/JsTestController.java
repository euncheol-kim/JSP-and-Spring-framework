package woo.edu.c.controller.jstest;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

@Controller
public class JsTestController {
	@RequestMapping(value = "/test", method = RequestMethod.GET)
	public String getTestPage() {
		return "/test/JsTestPage";
	}
}
