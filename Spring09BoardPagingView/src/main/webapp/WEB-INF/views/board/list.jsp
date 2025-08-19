<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%@ include file="../includes/header.jsp"%>

<div class="row">
	<div class="col-lg-12">
		<h1 class="page-header">Tables</h1>
	</div>
</div>
<div class="row">
	<div class="col-lg-12">
		<div class="panel panel-default">
			<div class="panel-heading">
				Board List Pages
				<button type="button" id="regBtn" class="btn btn-xs pull-right btn-primary">
					Register New Board
				</button>
			</div>
			<div class="panel-body">
				<table width="100%" class="table table-striped table-bordered table-hover">
					<thead>
						<tr>
							<th>#번호</th>
							<th>제목</th>
							<th>작성자</th>
							<th>작성일</th>
							<th>수정일</th>
						</tr>
						<c:forEach items="${list }" var="board">
							<tr>
								<th><c:out value="${board.bno }" /></th>
								<th>
<!-- 페이징 코딩 전 => 글 상세보기 /board/get?bno=글번호값만 전달 -->
<%-- 									<a href="/board/get?bno=<c:out value='${board.bno }'/>"> --%>
<%-- 										<c:out value="${board.title }" /> --%>
<!-- 									</a> -->
<!-- 페이징 코딩 => 글 상세보기에 pageNum과 amount도 함께 전달 
                    => (여기서는)스크립트로 순순히 번호만 출력하도록 코딩 
     (참고) 쿼리스트링 방식도 나쁜 방식은 아님. 단, 복잡한 링크를 생성해야 됨 (예) ?pageNum=xx&amount=xx  -->
									<a class="move" href='<c:out value="${board.bno }"/>'>
										<c:out value="${board.title }" />
									</a>
								</th>
								<th><c:out value="${board.writer }" /></th>
								<th><fmt:formatDate pattern="yyyy-MM-dd" value="${board.regdate }"/></th>
								<th><fmt:formatDate pattern="yyyy-MM-dd" value="${board.updateDate }"/></th>
							</tr>						
						</c:forEach>
					</thead>
				</table>
<!-- #a. 페이징 번호 출력 
	= BoardController PageDTO를 model에 담아서 보냄 -> 화면에 페이지 번호들을 출력함
	  (예) 현재 total은 123으로 지정 -> 5페이지로 조회하면 next값은 true값이 되어야 함 -->
				<div class='pull-right'>
					<ul class="pagination">

						<c:if test="${pageMaker.prev}">
							<li class="paginate_button previous">
								<a href="${pageMaker.startPage -1}">Previous</a>
							</li>
						</c:if>

						<c:forEach var="num" begin="${pageMaker.startPage}" end="${pageMaker.endPage}">
							<li class='paginate_button ${pageMaker.cri.pageNum == num ? "active":"" } '>
								<a href="${num}">${num}</a>
							</li>
						</c:forEach>

						<c:if test="${pageMaker.next}">
							<li class="paginate_button next">
								<a href="${pageMaker.endPage +1}">Next</a>
							</li>
						</c:if>

					</ul>
				</div>
				<!--  end Pagination -->
			</div>				
<!-- /#a. 페이징 번호 출력 -->
<!-- #b. 실제 클릭하면 동작 -->
			<form action="/board/list" method="get" id="actionForm">
				<input type="hidden" name="pageNum" value="${pageMaker.cri.pageNum }">
				<input type="hidden" name="amount" value="${pageMaker.cri.amount }">
			</form>
<!-- /#b. 실제 클릭하면 동작 -->

			<!-- Modal -->
			<div class="modal fade" id="myModal" tabindex="-1" role="dialog"
				aria-labelledby="myModalLabel" aria-hidden="true">
				<div class="modal-dialog">
					<div class="modal-content">
						<div class="modal-header">
							<button type="button" class="close" data-dismiss="modal"
								aria-hidden="true">&times;</button>
							<h4 class="modal-title" id="myModalLabel">Modal title</h4>
						</div>
						<div class="modal-body">처리가 완료되었습니다.</div>
						<div class="modal-footer">
							<button type="button" class="btn btn-default"
								data-dismiss="modal">Close</button>
							<button type="button" class="btn btn-primary"
								data-dismiss="modal">Save changes</button>
						</div>
					</div>
				</div>
			</div>
			<!-- /Modal -->				
		</div>
	</div>
</div>
<%@ include file="../includes/footer.jsp"%>

<script type="text/javascript">
	$(document).ready(function(){
		/* 모달창 스크립트 */
		// 글번호 변수에 담기
		var result = '<c:out value= "${result}"/>';
		
		// 실행 함수 호출
		checkModal(result);
		
/** 뒤로가기 문제 해결 = 모달창 한번 보여준 후 스택의 상단에 모달창이 필요하지 않다는 표시를 해 주어야 함 */
// {} = 현재 페이지와 관련된 정보 = 현재 상태를 나타내는 객체
// 두번째 인수 = 새로운 URL => null이므로 현재 URL이 변경되지 않음
// 세번째 인수 = 제목 => 큰 의미 없는 인수값
	history.replaceState({},null,null);
	
	// 모달창 실행 함수 | history 브라우저 동작을 스택으로 기록하면서 쌓아놓음. 등록-모달-목록-조회-(뒤로가기)모달 순
	function checkModal(result) {
		if(result === '' || history.state){ // 글번호가 없거나, 또는 history 상태 체크(=처음 실행시 모달창 보임)
			return;
		}
		if(parseInt(result) > 0){
			$('.modal-body').html("게시글 " + parseInt(result) + " 번이 등록되었습니다.");
		}
		$("#myModal").modal("show");
	}
	
	/* 글쓰기 버튼 스크립트 */
	$('#regBtn').on('click',function(){
		location.href = "/board/register";
	});
	
	/* #c. 페이지 번호 클릭 스크립트 */
	var actionForm = $("#actionForm");
	$(".paginate_button a").on('click',function(e){
		e.preventDefault();
		// pageNum에 클릭된 페이지 번호 값 할당 = (예)2면 pageNum=2 나오도록
		actionForm.find("input[name='pageNum']").val($(this).attr("href"));
		// 폼 전송
		actionForm.submit();
	});
	
	/* 조회 페이지 스크립트 = 기존 링크 방식으로 스크립트로 변경 */
	$(".move").on('click',function(e){
		e.preventDefault();
		// hidden값으로 href 속성값 bno를 추가로 전송하기 위해 append()사용
		actionForm.append("<input type='hidden' name='bno' value='"
				+ $(this).attr("href")+ "'>");
		actionForm.attr("action","/board/get");
		actionForm.submit();
	});
	
	
});
</script>



