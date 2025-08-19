package org.zerock.domain;
/* pageNum과 amount값을 전달하는 용도의 클래스 */

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Setter
@Getter
@ToString
public class Criteria {
	private int pageNum;
	private int amount;
	
	// 생성자를 통해서 기본값을 1페이지, 10개로 지정
	public Criteria() {
		this(1,10);
	}
	public Criteria(int pageNum, int amount) {
		this.pageNum = pageNum;
		this.amount = amount;
	}
}
