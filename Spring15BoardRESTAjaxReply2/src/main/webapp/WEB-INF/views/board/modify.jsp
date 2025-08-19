<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ include file="../includes/header.jsp" %>

<div class="row">
	<div class="col-lg-12">
		<h1 class="page-header"> Board Modify / Delete Page </h1>
	</div>
</div>

<div class="row">
	<div class="col-lg-12">
		<div class="panel panel-default">
			<div class="panel-heading"> Board Modify / Delete Page </div>
			<div class="panel-body">
				<form role="form" action="/board/modify" method="post">
					<input type="hidden" name="pageNum" value='<c:out value="${cri.pageNum }" />'>
					<input type="hidden" name="amount" value='<c:out value="${cri.amount }" />'>
<!-- 검색 처리 = 수정페이지 -->						
					<input type="hidden" name="type" value='<c:out value="${pageMaker.cri.type }" />'/>				
					<input type="hidden" name="keyword" value='<c:out value="${pageMaker.cri.keyword }" />'/>	
					
					<div class="form-group">
						<label>Bno</label>
						<input type="text" class="form-control" name="bno" value='<c:out  value="${board.bno }"/>' 
							readonly="readonly">
					</div>
					<div class="form-group">
						<label>Title</label>
						<input type="text" class="form-control" name="title" value='<c:out  value="${board.title }"/>'>
					</div>
					<div class="form-group">
						<label>Text Area</label>
						<textarea name="content" rows="3" class="form-control"><c:out value="${board.content }"/></textarea>
					</div>
					<div class="form-group">
						<label>Writer</label>
						<input type="text" class="form-control" name="writer" value='<c:out  value="${board.writer }"/>' 
							readonly="readonly">
					</div>
					
					<div class="form-group">
						<label>RedDate</label>
						<input type="text" class="form-control" name="regdate"
							value='<fmt:formatDate pattern="yyyy/MM/dd" value="${board.regdate }"/>'
							readonly="readonly">
					</div>
					<div class="form-group">
						<label>Update Date</label>
						<input type="text" class="form-control" name="updateDate"
							value='<fmt:formatDate pattern="yyyy/MM/dd" value="${board.updateDate }"/>'
							readonly="readonly">
					</div>
					<button type="submit" data-oper='modify' class="btn btn-default">Modify</button>
					<button type="submit" data-oper='remove' class="btn btn-danger">Remove</button>
					<button type="submit" data-oper='list' class="btn btn-info">List</button>
				</form>
			</div>
		</div>
	</div>
</div>
<!-- '삭제' 버튼 클릭시 /board/remove 처리하도록 연동 -->
<script type="text/javascript">
$(document).ready(function(){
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
/* 페이징 스크립트 추가 */		
			/* a. form 태그 필요한 부분만 잠시 복사(clone)해서 보관 */
			var pageNumTag = $("input[name='pageNum']").clone();
			var amountTag = $("input[name='amount']").clone();
			/* b. form태그 내 모든 내용은 지움 */
			formObj.empty();
			/* c. 이후, 다시 필요한 태그들만 추가해서 /board/list를 호출 */
			formObj.append(pageNumTag);
			formObj.append(amountTag);
		}
		// 폼 submit 실행
		formObj.submit();
	});
});


</script>



















<%@ include file="../includes/footer.jsp" %>