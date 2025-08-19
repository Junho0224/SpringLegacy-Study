/*
   JavaScript 준비
      : jsp내 댓글에 대한 처리는 하나의 페이지에서 모든 작업이 이루어짐 => 조금 복잡함
         => 기존과 달리 JavaScript와 동적으로 만들어지는 HTML로 처리하기 때문에 (각단계)를 주의해서 작성해야함
   JavaScript 모듈
      = 화면에서 사용되는 jQuery는 막강한 기능과 다양한 플러그인을 통해 많은 프로젝트에서 기본으로 사용됨
      = 특히 Ajax를 이용하는 경우, jQuery 함수를 이용->너무 쉽게 처리할 수 있어서 많이 사용
      = 화면내 JavaScript 처리시 -> 이벤트, DOM처리, Ajax처리 등이 섞여서 유지보수시 어려울 수 있으므로 => 모듈화 해야 함       
   
   # JavaScript 모듈패턴
     : 관련 있는 함수들을 하나의 모듈처럼 묶음으로 구성하는 것을 의미
       여러 함수즐이 메서드화 되므로 객체지향 구조에 적합 
       => JavaScript의 클로져을 이용하는 것이 대표적인 방법
         => js의 클로저(지역변수를 외부에서 접근해서 전역변수처럼 쓰는 것)
*/
console.log("Reply Module.....");
/* 모듈 구성 
   = Java 클래스처럼 JavaScript를 이용해서 메서드를 가지는 객체를 구성
   = JavaScript의 즉시 실행함수 + {} 를 이용해서 객체를 구성 
     => 즉시 실행함수 = 함수의 실행결과가 바깥쪽에 선언된 변수에 할당 됨 
*/
/* 모듈 연동 테스트 */
// var replyService = (function(){
//    return { name: "AAAA", };
// })();

/* 등록 처리 테스트 = 모듈패턴은 즉시 실행하는 함수 내부에서 필요한 메서드를 구성해서 객체를 구성하는 방식 */
// var replyService = (function(){
//    function add(reply, callback) {
//       console.log("reply......");
//    }
//    return { add: add};
// })();

/* 
   개발자 도구 console 탭 = replyService객체의 (내부)에서는 add라는 메서드가 보이는 형태
                            (외부)에서는 replyService.add(객체,콜백)를 전달하는 형태로 호출 가능
                            => Ajax호출은 감춰져 있기 때문에 코드를 좀 더 깔끔하게 작성가능
                            => reply.js 내에 add 함수 = Ajax를 이용해서 POST 방식으로 호출하는 코드를 작성 */
/* 등록  */
var replyService = (function(){
   function add(reply, callback, error){
      console.log("Reply Module......");
      // 제이쿼리의 ajax 메서드 사용
      $.ajax({
         type: "post",
         url: "/replies/new",
         data: JSON.stringify(reply),
         // 전송타입 JSON 타입
         contentType: "application/json;charset=utf-8",
         success: function(result, status, xhr) {
            if(callback) {
               callback(result);
            }
         },
         error: function (xhr, status, er) {
	        if (error) {
	          error(er);
	        }
	      },
      });
   }
   return {
      add:add
   };                                                                                                                          
})();





















