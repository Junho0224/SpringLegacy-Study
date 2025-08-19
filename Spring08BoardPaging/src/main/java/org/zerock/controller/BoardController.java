package org.zerock.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.zerock.domain.BoardVO;
import org.zerock.domain.Criteria;
import org.zerock.service.BoardService;

import lombok.AllArgsConstructor;
import lombok.extern.log4j.Log4j;

/* BoardController 컨트롤러 */
@Controller
@Log4j
@RequestMapping("/board/*")
@AllArgsConstructor
public class BoardController {
	// 의존성 주입 = 생성자를 만들고 자동으로 주입되도록 함
	private BoardService service;
	
	/*
	 * // 목록 = 페이징 전체목록이 있기에 주석처리
	 * 
	 * @GetMapping("/list") public void list(Model model) { log.info("list => ");
	 * model.addAttribute("list",service.getList()); }
	 */
	// 페이징 목록 = list 호출시 페이징 정보를 추가하여 model객체 list에 담은 후 view
	@GetMapping("/list")
	public void list(Criteria cri, Model model) {
		log.info("List -> " + cri );
		model.addAttribute("list", service.getList(cri));
		
	}
	

	@GetMapping("/register")
	public void register() {}
	@PostMapping("/register")
	public String register(BoardVO board, RedirectAttributes rttr) {
		log.info("register => " + board);
		service.register(board);
		return "redirect:/board/list";
	}
	

//	@GetMapping("/get") // 글 조회만
	@GetMapping({"/get", "/modify"})
	public void get(@RequestParam("bno") Long bno, Model model) {
		log.info("/get.... or /modify....");
		model.addAttribute("board", service.get(bno));
	}
	

	@PostMapping("/modify")
	public String modify(BoardVO board, RedirectAttributes rttr) {
		log.info("modify => " + board);
		if(service.modify(board)) {
			rttr.addFlashAttribute("result","success");
		}
		// 목록으로 이동
		return "redirect:/board/list";
	}
	

	@PostMapping("/remove")
	public String remove(@RequestParam("bno") Long bno, RedirectAttributes rttr) {
		log.info("remove....." + bno);
		if(service.remove(bno)) {
			rttr.addFlashAttribute("result","suceess");
		}
		return "redirect:/board/list";
	}
	/*================컨트롤러 작업 완료====================*/
	

}// eoc
