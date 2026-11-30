-- =========================================================
-- 이미 campmall DB를 만든 PC용: 상품 설명 끝에 색상을 붙인다 (AI 장비 추천이 색상으로 고를 수 있게)
-- HeidiSQL에서 campmall DB를 고른 뒤 이 파일을 열고 전체 실행(F9). 여러 번 실행해도 한 번만 붙는다.
-- (seed.sql로 DB를 새로 만들면 이미 들어 있으므로 실행할 필요 없음)
-- =========================================================

SET NAMES utf8mb4;
USE campmall;

UPDATE product SET description = CONCAT(IFNULL(description, ''), ' 색상: 옐로(노란색), 바닥은 네이비.') WHERE name = '솔바람 패밀리 돔 텐트 4~5인' AND IFNULL(description, '') NOT LIKE '%색상:%';
UPDATE product SET description = CONCAT(IFNULL(description, ''), ' 색상: 차콜 그레이(짙은 회색).') WHERE name = '솔바람 렉타 타프 L' AND IFNULL(description, '') NOT LIKE '%색상:%';
UPDATE product SET description = CONCAT(IFNULL(description, ''), ' 색상: 올리브 그린 + 라임(연두색).') WHERE name = '들풀 원터치 백패킹 텐트 2인' AND IFNULL(description, '') NOT LIKE '%색상:%';
UPDATE product SET description = CONCAT(IFNULL(description, ''), ' 색상: 네이비(남색).') WHERE name = '별밤공방 머미형 동계 침낭' AND IFNULL(description, '') NOT LIKE '%색상:%';
UPDATE product SET description = CONCAT(IFNULL(description, ''), ' 색상: 샌드 베이지.') WHERE name = '별밤공방 자충 매트 5cm' AND IFNULL(description, '') NOT LIKE '%색상:%';
UPDATE product SET description = CONCAT(IFNULL(description, ''), ' 색상: 옐로(노란색).') WHERE name = '들풀 접이식 발포 매트' AND IFNULL(description, '') NOT LIKE '%색상:%';
UPDATE product SET description = CONCAT(IFNULL(description, ''), ' 색상: 샌드 베이지 천 + 블랙 프레임, 나무 팔걸이.') WHERE name = '하루캠프 릴렉스 체어' AND IFNULL(description, '') NOT LIKE '%색상:%';
UPDATE product SET description = CONCAT(IFNULL(description, ''), ' 색상: 다크 그레이(짙은 회색) 상판 + 블랙 다리.') WHERE name = '하루캠프 알루미늄 롤 테이블' AND IFNULL(description, '') NOT LIKE '%색상:%';
UPDATE product SET description = CONCAT(IFNULL(description, ''), ' 색상: 블랙(검정).') WHERE name = '하루캠프 경량 야전침대' AND IFNULL(description, '') NOT LIKE '%색상:%';
UPDATE product SET description = CONCAT(IFNULL(description, ''), ' 색상: 블랙 + 실버 상판.') WHERE name = '모닥 투버너 가스 스토브' AND IFNULL(description, '') NOT LIKE '%색상:%';
UPDATE product SET description = CONCAT(IFNULL(description, ''), ' 색상: 실버(스테인리스).') WHERE name = '모닥 스테인리스 코펠 세트 4인' AND IFNULL(description, '') NOT LIKE '%색상:%';
UPDATE product SET description = CONCAT(IFNULL(description, ''), ' 색상: 블랙.') WHERE name = '모닥 무쇠 그리들 팬 33cm' AND IFNULL(description, '') NOT LIKE '%색상:%';
UPDATE product SET description = CONCAT(IFNULL(description, ''), ' 색상: 올리브 그린 + 나무 받침.') WHERE name = '노을빛 충전식 LED 랜턴' AND IFNULL(description, '') NOT LIKE '%색상:%';
UPDATE product SET description = CONCAT(IFNULL(description, ''), ' 색상: 코퍼(구리색).') WHERE name = '노을빛 클래식 오일 랜턴' AND IFNULL(description, '') NOT LIKE '%색상:%';
UPDATE product SET description = CONCAT(IFNULL(description, ''), ' 색상: 그레이 밴드 + 블랙 본체.') WHERE name = '노을빛 헤드랜턴 400루멘' AND IFNULL(description, '') NOT LIKE '%색상:%';
