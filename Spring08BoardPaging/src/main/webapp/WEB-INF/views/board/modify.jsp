<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ include file="../includes/header.jsp"%>
<!--
	 수정 페이지
		: 조회 페이지에서 -> GET 방식으로 화면 이동
	
	작업
	 a. get.jsp와 같지만, 수정 가능한 '제목', '내용'의 readonly 속성 삭제
	 b. POST 방식으로 처리하는 부분 = form 태그로 감쌈
	 c. 등록일/수정일 추가
	 d. 버튼 3개 type="submit" 변경
	 e. 자바스크립트 '삭제' 버튼 작업
 -->
<div class="row">
   <div class="col-lg-12">
      <h1 class="page-header"> Board Read </h1>
   </div>
</div>

<div class="row">
   <div class="col-lg-12">
      <div class="panel panel-default">
      		<div class="panel-heading"> Board Modify / Delete Page </div>
         	<div class="panel-body">
         		<!-- 폼 추가 -->
         		<form role="form" action="/board/modify" method="post">
         			<div class="form-group">
         				<label>Bno</label>
         				<input type="text" class="form-control" name="bno" value='<c:out value="${board.bno }"/>'
         				readonly="readonly" >
         			</div>
         			<div class="form-group">
         				<label>Title</label>
         				<input type="text" class="form-control" name="title" value='<c:out value="${board.title }"/>'>         				
         			</div>
         			<div class="form-group">
         				<label>Text Area</label>
         				<textarea name="content" rows="3" class="form-control"><c:out value="${board.content }"/></textarea>         				
         			</div>
         			<div class="form-group">
         				<label>Writer</label>
         				<input type="text" class="form-control" name="writer" value='<c:out value="${board.writer }"/>'
         				readonly="readonly" >         				
         			</div>
         			<div class="form-group">
         				<label>RedDate</label>
         				<input type="text" class="form-control" name="regDate"
         				 value='<fmt:formatDate pattern="yyyy/MM/dd" value="${board.regdate }"/>'
         				 readonly="readonly">         				
         			</div>
         			<div class="form-group">
         				<label>Update Date</label>
         				<input type="text" class="form-control" name="updateDate"
         				 value='<fmt:formatDate pattern="yyyy/MM/dd" value="${board.updateDate }"/>'
         				 readonly="readonly">         				
         			</div>
         			<!-- submit 변경 -->
         			<button type="submit" data-oper='modify' class="btn btn-default">Modify</button>
         			<button type="submit" data-oper='remove' class="btn btn-danger">Remove</button>
         			<button type="submit" data-oper='list' class="btn btn-info">List</button>
         			<!-- submit 변경 -->
         		</form>
         		<!-- 폼 추가 -->         		
         	</div>
      </div>
   </div>
</div>
<!-- '삭제' 버튼 클릭시 /board/remove 처리하도록 연동 -->
<script type="text/javascript">
$(doucment).ready(function(){
	// form 요소 할당
	var formObj = $("form");
	// 이벤트 button 클릭시
	$('button').on('click',function(e){
		e.preventDefault();
		// data-oper 값, 변수 할당
		var operation = $(this).data("oper");
		console.log(operation);
		if(operation === 'remove'){
			formObj.attr("action","/board/remove");
		}else if(operation === 'list'){
			formObj.attr("action","/board/list").attr("method","get");
			formObj.empty(); // 모든 내용을 삭제한 후 전송			
		}
		// 폼 submit 실행
		formObj.submit();
	});  
});
</script>



<%@ include file="../includes/footer.jsp"%>