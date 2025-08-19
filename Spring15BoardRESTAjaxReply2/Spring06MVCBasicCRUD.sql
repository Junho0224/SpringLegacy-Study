show user;
-- 오라클 시퀀스 생성 = 관습적 seq_로 시작
create sequence seq_board;
-- 테이블 생성 | bno가 pk
create table tbl_board (
  bno number(10,0),
  title varchar2(200) not null,
  content varchar2(2000) not null,
  writer varchar2(50) not null,
  regdate date default sysdate, 
  updatedate date default sysdate
);
-- PK 추가
alter table tbl_board add constraint pk_board 
primary key (bno);

-- 테이블 확인
select * from tbl_board;

-- 더미 데이터 추가
insert into tbl_board (bno, title, content, writer)
values (SEQ_BOARD.nextval, '테스트 제목', '테스트 내용', 'user00');

-- mysql과 달리 Oracle은 외부 작업시 commit을 해줘야 적용이 됨
commit;

-- BoardMapper 인터페이스
select * from tbl_board where bno > 0;