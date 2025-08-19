<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ include file="../includes/header.jsp" %>
<div class="row">
   <div class="col-lg-12">
      <h1 class="page-header">Tables</h1>
   </div>
   <!-- /.col-lg-12 -->
</div>
<!-- /.row -->
<div class="row">
   <div class="col-lg-12">
      <div class="panel panel-default">
         <div class="panel-heading">
         Board List Pages
         <button type="button" id="regBtn" class="btn btn-xs pull-right btn-primary">
         	Register New Board
         </button>
         </div>
         <!-- /.panel-heading -->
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
<!-- Model에 담아서 넘겨준 데이터 출력 -->
<c:forEach var="item" items="${list}">
                  <tr>
                     <th><c:out value="${item.bno}"/></th>
                     <th><a href="/board/get?bno=<c:out value="${item.bno}"/>"><c:out value="${item.title}"></c:out></a></th>
                     <th><c:out value="${item.content}"/></th>
                     <th><fmt:formatDate pattern="yyyy-MM-dd" value="${item.regdate }"/></th>
                     <th><fmt:formatDate pattern="yyyy-MM-dd" value="${item.updateDate }"/></th>
                  </tr>
</c:forEach>
               </thead>
            </table>
            
<!-- Modal 추가 작업 -->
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
<!-- /Modal 추가 작업 -->             
         </div>
         <!-- end panel-body -->
      </div>
      <!-- end panel -->
   </div>
</div>
<!-- /.row -->

<%@ include file="../includes/footer.jsp" %>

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
   
   var Button = $('#regBtn');
   
   Button.click(function(){
	   location.href = "/board/register";
   });   
   
   
});
</script>
