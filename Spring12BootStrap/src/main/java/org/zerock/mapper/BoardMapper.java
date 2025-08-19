package org.zerock.mapper;
/* BoardMapper 인터페이스 */

import java.util.List;

import org.apache.ibatis.annotations.Select;
import org.zerock.domain.BoardVO;
import org.zerock.domain.Criteria;

public interface BoardMapper {
	public List<BoardVO> getList();
	public void insert(BoardVO board);
	public void insertSelectKey(BoardVO board);
	public BoardVO read(Long bno);
	public int delete(Long bno);
	public int update(BoardVO board);
	
	/* Mybatis 페이징 인터페이스 */
	public List<BoardVO> getListWithPaging(Criteria cri);
	
    /* Mybatis 전체 데이터 개수 처리 */
	public int getTotalCount(Criteria cri);
	
} 
