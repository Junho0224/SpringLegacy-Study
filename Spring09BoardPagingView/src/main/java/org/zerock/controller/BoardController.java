package org.zerock.controller;
/* BoardController 컨트롤러 */
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.zerock.domain.BoardVO;
import org.zerock.domain.Criteria;
import org.zerock.domain.PageDTO;
import org.zerock.service.BoardService;

import lombok.AllArgsConstructor;
import lombok.extern.log4j.Log4j;

@Controller
@Log4j
@RequestMapping("/board/*")
@AllArgsConstructor
public class BoardController {
	// 의존성 주입 = 생성자를 만들고 자동으로 주입되도록 함
	private BoardService service;
	
	
	// 페이징 목록
	@GetMapping("/list")
	public void list(Criteria cri, Model model) {
		log.info("list => " + cri);
		model.addAttribute("list", service.getList(cri));
		
/* 페이지 작업 추가 코딩 = 하단 페이징 갯수 10개로 고정*/
		// PageDTO 클래스 객체 만들어 화면에 전달 | 123은 전체 데이터 임의의 수
//		model.addAttribute("pageMaker", new PageDTO(cri, 123));
		
/* 페이징 최종 작업 추가 코딩 = 하단 페이징 갯수 동적 데이터로 바뀜 */
		int total = service.getTotal(cri);
		log.info("총 글갯수 => " + total);
		model.addAttribute("pageMaker", new PageDTO(cri, total));
	}
	
	@GetMapping("/register")
	public void register() {}
	@PostMapping("/register")
	public String register(BoardVO board, RedirectAttributes rttr) {
		log.info("register => " + board);
		service.register(board);
		rttr.addFlashAttribute("result", board.getBno());
		return "redirect:/board/list";
	}
	
	// 페이징 후 = @ModelAttribute 사용하여 페이징 관련 파라미터 처리
	@GetMapping( {"/get","/modify"} )
	public void get(@RequestParam("bno") Long bno, @ModelAttribute("cri") Criteria cri, 
			Model model) { // Criteria 파라미터 추가해서 받고 전달
		log.info("/get...or /modify...");
		model.addAttribute("board", service.get(bno));
	}
	
// 페이징 후 = @ModelAttribute 사용하여 페이징 관련 파라미터 처리	
	@PostMapping("/modify")
	public String modify(BoardVO board, @ModelAttribute("cri") Criteria cri, RedirectAttributes rttr) {
		log.info("modify => " + board);
		if(service.modify(board)) {
			rttr.addFlashAttribute("result","success");
		}
		// 추가 = pageNum과 amount값 가지고 이동
		rttr.addAttribute("pageNum", cri.getPageNum());
		rttr.addAttribute("amount", cri.getAmount());

		return "redirect:/board/list";
	}
	
// 페이징 후 = @ModelAttribute 사용하여 페이징 관련 파라미터 처리	
	@PostMapping("/remove")
	public String remove(@RequestParam("bno") Long bno, @ModelAttribute("cri") Criteria cri, RedirectAttributes rttr) {
		log.info("remove....." + bno);
		if(service.remove(bno)) {
			rttr.addFlashAttribute("result","suceess");
		}
		// 추가 = pageNum과 amount값 가지고 이동
		rttr.addAttribute("pageNum", cri.getPageNum());
		rttr.addAttribute("amount", cri.getAmount());
		return "redirect:/board/list";
	}

}// eoc
