package org.zerock.service;
/* ReplyService 인터페이스 */

import java.util.List;

import org.zerock.domain.Criteria;
import org.zerock.domain.ReplyPageDTO;
import org.zerock.domain.ReplyVO;

public interface ReplyService {
	/* a. 댓글 등록 */
	public int register(ReplyVO vo);
	/* b. 댓글 가져오기 */
	public ReplyVO get(Long rno);
	/* c. 댓글 수정 */
	public int modify(ReplyVO vo);
	/* d. 댓글 삭제 */
	public int remove(Long rno);
	/* e. 해당 글 댓글 목록 */
	public List<ReplyVO> getList(Criteria cri, Long bno);
	
/* 댓글 숫자 파악 = bno에 해당하는 댓글 숫자 구하기 */
	// 게시물의 댓글을 페이지별로 나누어 반환 = 댓글 목록 페이징
	public ReplyPageDTO getListPage(Criteria cri, Long bno);

}
