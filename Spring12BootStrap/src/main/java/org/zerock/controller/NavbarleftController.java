package org.zerock.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.zerock.service.BoardService;

import lombok.AllArgsConstructor;
import lombok.extern.log4j.Log4j;

@Controller
@RequestMapping("/navbarleft/*")
public class NavbarleftController {
	
	@RequestMapping("/dashboard")
	public String dashboard() {
	    return "navbarleft/dashboard";
	}
	
	@RequestMapping("/flot")
	public String flot() {
	    return "navbarleft/flot";
	}
	
	@RequestMapping("/table")
	public String table() {
	    return "navbarleft/table";
	}
	
	@RequestMapping("/forms")
	public String forms() {
	    return "navbarleft/forms";
	}
	
	@RequestMapping("/panelswells")
	public String panelswells() {
	    return "navbarleft/panelswells";
	}
	@RequestMapping("/multi")
	public String multi() {
	    return "navbarleft/multi";
	}
	@RequestMapping("/blank")
	public String blank() {
	    return "navbarleft/blank";
	}
}
