package org.zerock.mapper;
/* 
   BoardMapperTests = 테스트 코드
    : 스프링을 이용 BoardMapper 인터페이스의 구현체를 주입받아 동작 되는 개념 
 */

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
   
   // 목록 테스트 = select
   @Test
   public void testGetList() {
      mapper.getList().forEach(board -> log.info(board));
   }
   
   // 게시글 추가 테스트 = insert
   @Test
   public void testInsert() {
      BoardVO board = new BoardVO();
      board.setTitle("Test 작성 제목");
      board.setContent("Test 작성 내용");
      board.setWriter("Test 글쓴이");
      mapper.insert(board);
      log.info(board);
   }
   
   // 게시글 추가 테스트 = SelectKey + insert
   @Test
   public void testInsertSelectKey() {
      BoardVO board = new BoardVO();
      board.setTitle("Test 작성 제목 select key");
      board.setContent("Test 작성 내용 select key");
      board.setWriter("Test 글쓴이 select key");
      mapper.insertSelectKey(board);
      log.info(board);
   }
   
   // 게시글 읽기 테스트 = select => 1번 글 읽기
   @Test
   public void testRead() {
      BoardVO board = mapper.read(3L);
      log.info(board);
   }
   // 게시글 삭제 테스트 = delete => 3번 글 삭제 하기
   @Test
   public void testDelete() {
      log.info("Delete Count : " + mapper.delete(3L));
   }
   // 게시글 수정 테스트 = update => 2번 글 수정 하기 = 소스캡쳐, 넘버링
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
   
   // 페이징 테스트 = Criteria 1, 5
   @Test
   public void testPaging() {
      Criteria cri = new Criteria();
      cri.setPageNum(1);
      cri.setAmount(5);
      List<BoardVO> list = mapper.getListWithPaging(cri);
      list.forEach(board -> log.info(board.getBno()));
   }
   
   // 검색 조건 테스트 = Criteria 객체 type과 keyword 사용하여 원하는 SQL이 생성되는 지 확인 하기 위함 임
   @Test
   public void testSerach() {
      Criteria cri = new Criteria();
      cri.setKeyword("내용");
      // 3가지 경우 SQL문 테스트
//      cri.setType("T");
//      cri.setType("W");
      cri.setType("TC");
      List<BoardVO> list = mapper.getListWithPaging(cri);
      list.forEach(board -> log.info(board));
   }
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   

}
