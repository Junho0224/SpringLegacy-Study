package org.zerock.domain;
/* 필드명과 DB 컬럼명 맞춰줘야 함 */
import java.util.Date;
import lombok.Data;
@Data
public class BoardVO {
	private Long bno;
	private String title;
	private String content;
	private String writer;
	private Date regdate;
	private Date updateDate;
}
