package org.zerock.controller;

import java.util.HashMap;
import java.util.Map;

import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.zerock.domain.SampleVO;

import lombok.extern.log4j.Log4j;

/* 순수한 데이터를 반환하는 형태, 다양한 포멧의 데이터를 전송할 수 있음 = 주로 a. 일반문자열 b. JSON c. XML */
@RestController // @Controller + @ResponseBody 를 포함하므로 REST API 컨트롤러에 적합
//@Controller
@Log4j
@RequestMapping("/sample")
public class SampleController {
   /* produces 속성 = 해당 메서드가 생산하는 MIME 타입을 의미함 => 속성값으로 코딩 */
   @GetMapping(value = "/getText", produces = "text/plain;charset=utf-8")
   public String getText() {
      // MediaType 클래스 사용 MIME TYPE 알아내기
      log.info("MIME TYPE => " + MediaType.TEXT_PLAIN_VALUE);
      // REST 방식이므로 단순 문자열 출력 가능 | @Controller는 JSP등 뷰 페이지 출력
      return "안녕하세요";
   }
   
   /* 객체 반환 */
   @GetMapping(value = "/getSample", produces = { MediaType.APPLICATION_JSON_VALUE,
            MediaType.APPLICATION_XML_VALUE })
   public SampleVO getSample() {
      return new SampleVO(111, "수돌", "재돌");
   }
   /* 객체 반환2 */
   @GetMapping(value= "/getSample2", produces = { MediaType.APPLICATION_JSON_VALUE,
         MediaType.APPLICATION_XML_VALUE })
   public SampleVO getSample2() {
      return new SampleVO(222, "토꺵", "이지");
   }
   
   /* 맵 = '키와 값'을 가지는 하나의 객체로 간주 | {키명:키값} */
   @GetMapping(value = "/getMap", produces = { MediaType.APPLICATION_JSON_VALUE,
         MediaType.APPLICATION_XML_VALUE })
   public Map<String, SampleVO> getMap() {
      Map<String, SampleVO> map = new HashMap<>();
      map.put("MapKey", new SampleVO(333, "mcssam", "gimssam"));
      return map;
   }
   
/* ResponseEntity 타입 
   = REST 방식에서 요청한 쪽에서 데이터를 받은 후, 데이터가 정상인지 비정상인지 구분할 수 있게 확실한 방법을 제공해야 함
   = 데이터와 함께 HTTP 헤더 상태 메세지 등을 같이 전달하는 용도로 사용
     => 받는 입장에서 확실하게 결과를 알수 있음 */
   @GetMapping(value = "/check", params = {"height", "weight"}, produces = { MediaType.APPLICATION_JSON_VALUE,
         MediaType.APPLICATION_XML_VALUE })
   public ResponseEntity<SampleVO> check(Double height, Double weight){
      SampleVO vo = new SampleVO(0, "" + height, "" + weight);
      ResponseEntity<SampleVO> result = null;	
      
      if(height < 170) {
         result = ResponseEntity.status(HttpStatus.ACCEPTED).body(vo); // 202상태코드와 데이터 전송
      }else {
         result = ResponseEntity.status(HttpStatus.OK).body(vo); // 200상태코드와 데이터 전송
      }
      return result;
   }
   
/* @PathVariable = URL상에 경로 일부를 파라미터로 사용 가능 함 
   = URL 자체에 데이터를 식별할 수 있는 정보들을 표현하는 경우가 많으므로 사용됨 */   
   @GetMapping(value = "/product/{cat}/{pid}",produces = { MediaType.APPLICATION_JSON_VALUE,
         MediaType.APPLICATION_XML_VALUE })
   public String[] getPath(@PathVariable("cat") String cat, @PathVariable("pid") Integer pid) {
      return new String[] { "category : " + cat, "productId : " + pid };
   }
}
