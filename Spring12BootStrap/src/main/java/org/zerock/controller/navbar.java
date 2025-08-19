package org.zerock.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

import lombok.AllArgsConstructor;
import lombok.extern.log4j.Log4j;

@Controller
@RequestMapping("/navbar/*")
	public class navbar {
		
		@RequestMapping("/alarm")
		public String alarm() {
			return "navbar/alarm";
	}
		@RequestMapping("/login")
		public String login() {
			return "navbar/login";
	}
		
		@RequestMapping("/loginSetting")
		public String loginSetting() {
			return "navbar/loginSetting";
	}
		
		@RequestMapping("/mail")
		public String mail() {
			return "navbar/mail";
	}
		
		@RequestMapping("/task")
		public String task() {
			return "navbar/task";
	}
		
}
