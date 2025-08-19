package org.zerock.service;
/* ReplyService 구현 클래스 */
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.zerock.domain.Criteria;
import org.zerock.domain.ReplyPageDTO;
import org.zerock.domain.ReplyVO;
import org.zerock.mapper.ReplyMapper;

import lombok.Setter;
import lombok.extern.log4j.Log4j;

@Service
@Log4j
public class ReplyServiceImpl implements ReplyService {
	// 주입
	@Setter(onMethod_ = {@Autowired})
	private ReplyMapper mapper;

	/* a. 댓글 등록 */
	@Override
	public int register(ReplyVO vo) {
		log.info("register => " + vo);
		return mapper.insert(vo);
	}
	/* b. 댓글 가져오기 */
	@Override
	public ReplyVO get(Long rno) {
		log.info("get => " + rno);
		return mapper.read(rno);
	}

	/* c. 댓글 수정 */
	@Override
	public int modify(ReplyVO vo) {
		log.info("modify => " + vo);
		return mapper.update(vo);
	}

	/* d. 댓글 삭제 */
	@Override
	public int remove(Long rno) {
		log.info("remove => " + rno);
		return mapper.delete(rno);
	}

	/* e. 해당 글 댓글 목록 */
	@Override
	public List<ReplyVO> getList(Criteria cri, Long bno) {
		log.info("get Reply List of a Board => " + bno);
		return mapper.getListWithPaging(cri, bno);
	}
	
/* 댓글 숫자 파악 = bno에 해당하는 댓글 숫자 구하기 
	= 댓글의 총 갯수와 특정 페이지의 댓글 목록을 담아서 반환
	= 게시글에 대한 전체 댓글 수, 특정 페이지의 댓글 목록(list)을 담아서 반환
	= 특정 게시물의 댓글을 페이지별로 가져옴
*/	
	@Override
	public ReplyPageDTO getListPage(Criteria cri, Long bno) {
		// 리턴 = 두개의 정보를 하나의 DTO객체에 담아서 반환
		return new ReplyPageDTO(mapper.getCountByBno(bno), // 댓글의 총 갯수
				// 파라미터 cri = 검색조건에 따른 페이지 번호, 페이지당 항목수 정보 | bno = 게시물 번호
				mapper.getListWithPaging(cri, bno)); // 댓글 목록이 됨
	}
	
}//eoc
