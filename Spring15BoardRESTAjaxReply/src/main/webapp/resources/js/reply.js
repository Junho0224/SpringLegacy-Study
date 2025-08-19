/*
	JavaScript 준비
	 : JSP내 댓글에 대한 처리는 하나의 페이지에서 모든 작업이 이루어짐 => 조금 복잡함
	  => 기존과 달리 javaScript와 동적으로 만들어지는 HTML로 처리하기 때문에 (각단계)를 주의해서 작성해야 

	javaScript 모듈
	  = 화면에서 사용되는 jQuery는 막강한 기능과 다양한 플로그인을 통해 많은 프로젝트에서 기본으로 사용됨
	  = 특히 Ajax를 이용하는 경우, JQuery 함수를 이용 -> 너무 쉽게 처리 할 수 있어서 많이 사용
	  = 화면내 javaScript 처리시 -> 이벤트, DOM처리, Ajax처리 등이 섞여서 유지보수시 어려울 수 있으므로 => 모듈화 해야함

	# JavaScript 모듈패턴
	
*/
console.log("Reply Module......")
var replyService = {};