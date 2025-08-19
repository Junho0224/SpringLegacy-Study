package org.zerock.service;

import static org.junit.Assert.assertNotNull;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.test.context.ContextConfiguration;
import org.springframework.test.context.junit4.SpringJUnit4ClassRunner;
import org.zerock.domain.BoardVO;
import org.zerock.domain.Criteria;

import lombok.Setter;
import lombok.extern.log4j.Log4j;

/* BoardService Test 코드 */
// JUnit 테스트 환경 = 소스캡쳐, 넘버링
@RunWith(SpringJUnit4ClassRunner.class)
@ContextConfiguration("file:src/main/webapp/WEB-INF/spring/root-context.xml")
@Log4j
public class BoardServiceTests {
	@Setter(onMethod_ = @Autowired)
	private BoardService service;
	// 의존 객체 테스트
	@Test
	public void testExist() {
		log.info(service);
		assertNotNull(service);
	}
	
	// 등록
	@Test
	public void testRegister() {
		BoardVO board = new BoardVO();
		board.setTitle("서비스 - 글 제목");
		board.setContent("서비스 - 글 내용");
		board.setWriter("서비스 - kd");
		// 비즈니스의 BoardService 이용
		service.register(board);
		// 생성된 게시물 확인
		log.info("서비스 등록시 생성된 게시글의 번호 : " + board.getBno());
	}
	
	// 전체 목록 = 페이징 전체목록이 있기에 주석처리
	/*
	 * @Test public void testGetList() { service.getList().forEach(board ->
	 * log.info(board)); }
	 */
	
	// 글 조회 = 글번호 1번
	@Test
	public void testGet() {
		log.info("testGet => " + service.get(1L));
	}
	
	// 글 삭제 = 글번호 4번
	@Test
	public void testDelete() {
		log.info("Remove Result => " + service.remove(4L));
	}
	
	// 글 수정 = 특정한 게시물을 먼저 조회, 제목 수정후 업데이트
	@Test
	public void testUpdate() {
		BoardVO board = service.get(2L);
		if(board == null) {
			return;
		}
		board.setTitle("서비스-제목 수정");
		log.info("Modify Result => " + service.modify(board));
	}
	/*====================비즈니스 서비스계층 작업 완료============================*/
	// 페이징 전체 목록
	@Test
	public void testGetList() {
		service.getList(new Criteria(1,3)).forEach(board-> log.info(board));
	}
	
	
	
	
}// eoc
