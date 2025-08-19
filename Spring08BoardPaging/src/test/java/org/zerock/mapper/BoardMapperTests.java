package org.zerock.mapper;

import java.util.List;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.test.context.ContextConfiguration;
import org.springframework.test.context.junit4.SpringJUnit4ClassRunner;
import org.zerock.domain.BoardVO;
import org.zerock.domain.Criteria;

import lombok.Setter;
import lombok.extern.log4j.Log4j;

@RunWith(SpringJUnit4ClassRunner.class)
@ContextConfiguration("file:src/main/webapp/WEB-INF/spring/root-context.xml")
@Log4j
public class BoardMapperTests {
	@Setter(onMethod_ = @Autowired)
	private BoardMapper mapper;

	@Test
	public void testGetList() {
		mapper.getList().forEach(board -> log.info(board));
	}

	@Test
	public void testInsert() {
		BoardVO board = new BoardVO();
		board.setTitle("Test 작성 제목");
		board.setContent("Test 작성 내용");
		board.setWriter("Test 글쓴이");
		mapper.insert(board);
		log.info(board);
	}

	@Test
	public void testInsertSelectKey() {
		BoardVO board = new BoardVO();
		board.setTitle("Test 작성 제목 select key");
		board.setContent("Test 작성 내용 select key");
		board.setWriter("Test 글쓴이 select key");
		mapper.insertSelectKey(board);
		log.info(board);
	}

	@Test
	public void testRead() {
		BoardVO board = mapper.read(3L);
		log.info(board);
	}

	@Test
	public void testDelete() {
		log.info("Delete Count : " + mapper.delete(3L));
	}

	@Test
	public void testUpdate() {
		BoardVO board = new BoardVO();
		board.setBno(2L);
		board.setTitle("Test 수정 제목");
		board.setContent("Test 수정 내용");
		board.setWriter("Test 수정 작성자");
		int count = mapper.update(board);
		log.info("Update Count => " + count);
	}
/*====================영속계층 작업 완료============================*/
	
	//페이징 테스트 = Criteria 1, 10
	@Test
	public void testPaging() {
		Criteria cri = new Criteria();
		cri.setPageNum(1);
		cri.setAmount(5);
		List<BoardVO> list = mapper.getListWithPaging(cri);
		list.forEach(board -> log.info(board.getBno()));
	}
	
	
	
	
}
