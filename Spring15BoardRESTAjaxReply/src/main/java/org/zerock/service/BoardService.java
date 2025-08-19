package org.zerock.service;
/*  BoardService 인터페이스
	= 메서드명은 현실적인 로직의 이름을 붙이는 것이 관례임*/

import java.util.List;

import org.zerock.domain.BoardVO;
import org.zerock.domain.Criteria;

public interface BoardService {
	public void register(BoardVO board);
	// 페이징 전체 목록을 가져올 것이므로 주석처리
	// public List<BoardVO> getList();
	public BoardVO get(Long bno);
	public boolean modify(BoardVO board);
	public boolean remove(Long bno);
	// 페이징 전체 목록
	public List<BoardVO> getList(Criteria cri);
	// 전체 데이터 갯수
	public int getTotal(Criteria cri);
}
