<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ include file="../includes/header.jsp" %>
<div class="row">
   <div class="col-lg-12">
      <h1 class="page-header">Board Register</h1>
   </div>
</div>

<div class="row">
   <div class="col-lg-12">
      <div class="panel panel-default">

         <div class="panel-heading">Board Register</div>
         <!-- /.panel-heading -->
         <div class="panel-body">
	         <form role="form" action="/board/register" method="post">
	       		<div class="form-group">
	       			<label>Title</label>
	       			<!-- name값은 BoardVO 클래스의 필드명과 일치시켜야함 -->
	       			<input type="text" name="title"  class="form-control" />
	       		</div>
	       		<div class="form-group">
	       			<label>Text Area</label>
	       			<textarea name="content" rows="3" class="form-control"></textarea>
	       		</div>         	
	       		<div class="form-group">
	       			<label>Writer</label>
	       			<input type="text" name="writer" class="form-control"  />
	       		</div>
	       		<button type="submit" class="btn btn-default">
	       			Submit Button
	       		</button>
	       		<button type="reset" class="btn btn-default">
	       			Reset Button
	       		</button>
	         </form>       
         </div>
         <!--  end panel-body -->
      </div>
      <!--  end panel-body -->
   </div>
   <!-- end panel -->
</div>
<!-- footer 인클루드 -->