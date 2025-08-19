package org.zerock.controller;

import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import lombok.extern.log4j.Log4j;

@Controller
@Log4j
public class CommonController {
	@GetMapping("/accessError")
	public void accessDenied(Authentication auth, Model model) {
		log.info("접근 제한 메세지 => ");
		model.addAttribute("msg","접근 거부됨");
	}
	@GetMapping("/customLogin")
	//GET 방식으로 접근하고 에러 메세지와 로그아웃 메세지를 파라미터로 사용 가능
	public void loginInput(String error, String logout, Model model) {
		log.info("error => " + error);
		log.info("logout =>" + logout);
		if(error != null) {
			model.addAttribute("error", "로그인 정보 확인");
		}
		if(logout != null) {
			model.addAttribute("logout", "로그아웃!!");
		}
	}
	
	/* 커스텀 로그아웃 */
	@GetMapping("/customLogout")
	public void logoutGet() {
		log.info("Custom Logout!!");
	}
	
	
	
	
}
