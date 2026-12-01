-- 성민이가 seed.sql에 반영한 상품을 이미 만든 DB에 맞춘다. (schema.sql 을 다시 실행하지 않고 기존 회원·주문은 그대로 둔다)
--   1~3번 : 예전 이름(솔바람/들풀)일 때만 이름·가격·사진·설명을 seed.sql과 같게 바꾼다. 재고는 그대로 둔다.
--   17~28번 12개 : 같은 이름의 상품이 없을 때만 추가한다. 번호는 자동으로 붙는다. (여러 번 실행해도 중복 안 됨)
-- seed.sql 로 DB를 새로 만들었다면 이미 들어 있으므로 실행하지 않아도 된다.
SET NAMES utf8mb4;
USE campmall;

UPDATE product SET name = '돔 텐트 4~5인', price = 300000, image = '텐트1.webp',
 description = '앞뒤로 큰 출입문이 있는4~5인용 돔 텐트.'
WHERE productId = 1 AND name = '솔바람 패밀리 돔 텐트 4~5인';

UPDATE product SET name = '렉타 타프 L', price = 160000, image = '타프1.jpg',
 description = '4.4 x 5.6m 사각 타프. 폴 2개와 스트링 포함.'
WHERE productId = 2 AND name = '솔바람 렉타 타프 L';

UPDATE product SET name = '원터치 텐트 2인', price = 129000, image = '텐트_2.jpg',
 description = '무게 1.6kg의 가벼운 2인용 원터치 텐트.'
WHERE productId = 3 AND name = '들풀 원터치 백패킹 텐트 2인';

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '스노우피크 알파브리즈 (SD-480-IV-US) 돔 텐트', '텐트·타프', 875000, 4, '3c0414bf663bd09108e504134e0bbc0e.jpg',
 '11KG의 3~5인용 텐트 ', '2026-11-30 12:48:46'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '스노우피크 알파브리즈 (SD-480-IV-US) 돔 텐트');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT 'HD타프쉴드메베L (TP-511)', '텐트·타프', 598000, 5, '6ab6d56f1e542d97955da72f36564fce.jpg',
 '4.4KG, 본체, 스토퍼로프, 수납케이스, 폴 케이스, 펙 케이스 포함', '2026-11-30 12:57:44'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = 'HD타프쉴드메베L (TP-511)');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '스노우피크 그랜드오프톤 싱글1000 매트', '침낭·매트', 778000, 9, '53719eb50114b8ce7b92e7cddf345e08.jpg',
 '이불/1, 100x1,800mm, 매트/770x1,980mm', '2026-11-30 13:04:11'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '스노우피크 그랜드오프톤 싱글1000 매트');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '스노우피크 리빙쉘 2026 EDITION 템트', '텐트·타프', 1000000, 7, 'be743fb1071482bd58dc40f8521eebf81.jpg',
 '2인용 18KG텐트', '2026-11-30 13:06:59'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '스노우피크 리빙쉘 2026 EDITION 템트');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '노르디스크 아크틱 1400 침낭', '침낭·매트', 890000, 2, 'c6865f1234a00362e9a06961aab585ca.jpg',
 '립스톱 나일론 재질의 프리미엄 침낭', '2026-12-01 09:48:51'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '노르디스크 아크틱 1400 침낭');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '엑스패드 메가매트 맥스 듀오', '침낭·매트', 640000, 3, 'e94cbf2038eda65386b8edd5b05a943d.jpg',
 '2인용 매트, *매트, 미니 펌프, 수리 키트, 사이드와인더 보관 가방 포함\r\n', '2026-12-01 09:54:21'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '엑스패드 메가매트 맥스 듀오');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '스노우피크 리클라이닝 체어 와이드', '캠핑 가구', 768000, 9, '4ccbcd6856a7418be8967b6f088c16a5.jpg',
 '인체공학에 기반한 4단계 리클라이닝 기능을 탑재한 체어', '2026-12-01 09:56:57'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '스노우피크 리클라이닝 체어 와이드');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '소토 필드 테이블 블랙 (ST-630MBK) FIELD HOPPER 경량테이블', '캠핑 가구', 58000, 6, '9853379d0fc58931f22aad61d95bf58d.jpg',
 '알루미늄 재질의 미니 테이블\r\n크기: 297 × 210 × 78 mm / 수납시 : 297 × 110 × 19 mm', '2026-12-01 09:59:10'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '소토 필드 테이블 블랙 (ST-630MBK) FIELD HOPPER 경량테이블');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '노르디스크 롤드 우든 베드', '캠핑 가구', 290000, 0, '8ce942e6b83032e521816e9e8b7c811d.jpg',
 '높이 40cm, 세로 191cm, 너비 65cm의 원목소재  야전침대', '2026-12-01 10:02:35'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '노르디스크 롤드 우든 베드');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '헬리녹스 전립투 스토브원 Korean Grill Set', '버너·조리', 840000, 10, '79ef76fc6cadb1f394d79fe0efa28d24.jpg',
 '구이팬, 냄비, 뚜껑 3종세트의 알루미늄 소재의 스토브', '2026-12-01 10:05:40'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '헬리녹스 전립투 스토브원 Korean Grill Set');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '스노우피크 티탄3P 세트 (STW-001T) 티타늄 포트', '버너·조리', 56000, 87, 'fa878a2464ceb00a3d19ce9b58856e48.jpg',
 '티타늄 재질의 냄비 3종세트', '2026-12-01 10:07:44'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '스노우피크 티탄3P 세트 (STW-001T) 티타늄 포트');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '스노우피크 일본식 더치 오븐 26 (CS-520) 더치 오븐 냄비', '버너·조리', 368000, 5, 'b62010330ae549252763099ad5c99e43.jpg',
 '나가타현 쓰바메산조의 뛰어난 주물 생산기술에 의해 실현된 얇고 가벼운 더치오븐', '2026-12-01 10:11:12'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '스노우피크 일본식 더치 오븐 26 (CS-520) 더치 오븐 냄비');

-- 확인용
SELECT productId, name, category, price, stock, image FROM product ORDER BY productId;
