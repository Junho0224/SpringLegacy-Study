package org.zerock.mapper;
/* ReplyMapper 테스트 */

import java.util.List;
import java.util.stream.IntStream;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.test.context.ContextConfiguration;
import org.springframework.test.context.junit4.SpringRunner;
import org.zerock.domain.Criteria;
import org.zerock.domain.ReplyVO;

import lombok.Setter;
import lombok.extern.log4j.Log4j;

@RunWith(SpringRunner.class)
@ContextConfiguration("file:src/main/webapp/WEB-INF/spring/root-context.xml")
@Log4j
public class ReplyMapperTests {
	@Setter(onMethod_ = {@Autowired})
	private ReplyMapper mapper;
	
	@Test
	public void testMapper() {
		log.info(mapper);
	}
	
	/* a. 등록(create) 테스트 */
	// 테스트 시 DB 데이터에 실제 글 번호가 있는지 확인 후 테스트 데이터를 넣어줘야 함 => 원본글과 댓글은 PK,FK 관계이기 때문에
	private Long[] bnoArr = { 52L, 51L, 50L, 49L, 48L, 47L };
	@Test
	public void testCreate() {
		IntStream.rangeClosed(1, 10).forEach(i -> {
			ReplyVO vo = new ReplyVO();
			
			// 게시물의 번호
			vo.setBno(bnoArr[i % 5]);
			vo.setReply("댓글 추가테스트 " + i);
			vo.setReplyer("replyer" + i);
			
			mapper.insert(vo);
		});
	}
	/* b. 조회(read) 테스트 = DB에 실제 있는 rno로 테스트 */
	@Test
	public void testRead() {
		Long testRno = 38L;
		ReplyVO vo = mapper.read(testRno);
		log.info(vo);
	}
	/* c. 삭제(delete) 테스트 = DB에 실제 있는 rno로 테스트  */
	@Test
	public void testDelete() {
		mapper.delete(38L);
	}
	/* d. 수정(update) 테스트 = DB에 실제 있는 rno로 테스트  */
	@Test
	public void testUpdate() {
		Long testRno = 37L;
		ReplyVO vo = mapper.read(testRno);
		vo.setReply("댓글 수정");
		int count = mapper.update(vo);
		log.info("Update Count => " + count);
	}
	
/* 댓글 목록 테스트= @Param 사용 */
	@Test
	public void testList() {
		Criteria cri = new Criteria();
		List<ReplyVO> replies = mapper.getListWithPaging(cri, bnoArr[0]);
		replies.forEach(reply -> log.info(reply));
	}
	
	
	
	
}
