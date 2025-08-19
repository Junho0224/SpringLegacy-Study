package org.zerock.persistence;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.test.context.ContextConfiguration;
import org.springframework.test.context.junit4.SpringJUnit4ClassRunner;
import org.zerock.mapper.TimeMapper;

import lombok.Setter;
import lombok.extern.log4j.Log4j;

/*
 	Mapper �׽�Ʈ
 	 : Mybatis-spring = Mapper �������̽��� �̿��Ͽ�
 	  = ���� SQL ó���� �Ǵ� Ŭ������ �ڵ����� ����
 	  = �����ڴ� �������̽��� SQL���� �ۼ��ϴ� ������ε� ��� JDBC ó���� ������ ����
 */
@RunWith(SpringJUnit4ClassRunner.class)
@ContextConfiguration("file:src/main/webapp/WEB-INF/spring/root-context.xml")
@Log4j
public class TimeMapperTests {
	@Setter(onMethod_ = @Autowired)
	private TimeMapper timeMapper;
	
	/* Mybatis ������̼�*/
	@Test
	public void testGetTime() {
		log.info(timeMapper.getTime());
	}
	
	/* Mybatis XML ���*/
	@Test
	public void testGetTime2() {
		log.info(timeMapper.getTime2());
	}
}
