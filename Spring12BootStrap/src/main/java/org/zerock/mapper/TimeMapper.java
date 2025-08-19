package org.zerock.mapper;
/* Mapper 인터페이스 
	: Mybatis 어노테이션 이용 => SQL을 메서드에 추가하는 인터페이스
*/

import org.apache.ibatis.annotations.Select;

public interface TimeMapper {
	@Select("SELECT sysdate FROM dual")
	public String getTime();
/* (다음작업) Mapper 설정 = root-context.xml, 설정후 (Mapper 테스트 코드 작성) */	
	
	public String getTime2();
	/* (다음작업) src/main/resources > 각각 패키지명과 동일한 폴더 만든후 TimeMapper.xml 작성 
										=> 사용할 인터페이스명과 같은 이름으로 작성 */
	
	
	
	
	
}
