-- 성민이가 seed.sql에 반영한 상품을 이미 만든 DB에 맞춘다. (schema.sql 을 다시 실행하지 않고 기존 회원·주문은 그대로 둔다)
--   1~3번 : 예전 이름(솔바람/들풀)일 때만 이름·가격·사진·설명을 seed.sql과 같게 바꾼다. 재고는 그대로 둔다.
--   17~28번 12개 : 같은 이름의 상품이 없을 때만 추가한다. 번호는 자동으로 붙는다. (여러 번 실행해도 중복 안 됨)
-- seed.sql 로 DB를 새로 만들었다면 이미 들어 있으므로 실행하지 않아도 된다.
SET NAMES utf8mb4;
USE campmall;

UPDATE product SET name = '돔 텐트 4~5인', price = 300000, image = '텐트1.webp',
 description = '앞뒤로 큰 출입문이 있는 4~5인용 돔 텐트입니다. 출입문에 메시 창이 있어 바람이 잘 통하고, 가족 캠핑에 알맞은 크기입니다. 색상: 옐로(노란색), 바닥은 네이비.'
WHERE productId = 1 AND name = '솔바람 패밀리 돔 텐트 4~5인';

UPDATE product SET name = '렉타 타프 L', price = 160000, image = '타프1.jpg',
 description = '4.4 x 5.6m 크기의 사각(렉타) 타프입니다. 햇빛과 비를 넉넉하게 가려 주며, 폴 2개와 스트링이 함께 들어 있습니다. 색상: 차콜 그레이(짙은 회색).'
WHERE productId = 2 AND name = '솔바람 렉타 타프 L';

UPDATE product SET name = '원터치 텐트 2인', price = 129000, image = '텐트_2.jpg',
 description = '무게 1.6kg의 가벼운 2인용 원터치 텐트입니다. 펼치기만 하면 모양이 잡혀 혼자서도 쉽게 칠 수 있습니다. 색상: 올리브 그린 + 라임(연두색).'
WHERE productId = 3 AND name = '들풀 원터치 백패킹 텐트 2인';

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '스노우피크 알파브리즈 (SD-480-IV-US) 돔 텐트', '텐트·타프', 875000, 4, '3c0414bf663bd09108e504134e0bbc0e.jpg',
 '3~5인이 함께 쓰는 돔 텐트입니다. 무게는 11kg이며, 앞쪽으로 처마가 길게 나와 있어 신발이나 짐을 두기 좋습니다. 색상: 아이보리(밝은 베이지), 바닥은 브라운.', '2026-11-30 12:48:46'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '스노우피크 알파브리즈 (SD-480-IV-US) 돔 텐트');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT 'HD타프쉴드메베L (TP-511)', '텐트·타프', 598000, 5, '6ab6d56f1e542d97955da72f36564fce.jpg',
 '넓은 그늘을 만들어 주는 대형 타프입니다. 무게는 4.4kg이며, 본체와 스토퍼 로프, 수납 케이스, 폴 케이스, 펙 케이스가 함께 들어 있습니다. 색상: 브라운(갈색).', '2026-11-30 12:57:44'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = 'HD타프쉴드메베L (TP-511)');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '스노우피크 그랜드오프톤 싱글1000 매트', '침낭·매트', 778000, 9, '53719eb50114b8ce7b92e7cddf345e08.jpg',
 '이불과 매트가 한 세트로 된 1인용 침구입니다. 이불은 1,100 x 1,800mm, 매트는 770 x 1,980mm라 성인 한 명이 넉넉하게 누울 수 있습니다. 색상: 레드(빨간색) 이불 + 브라운 그레이 매트.', '2026-11-30 13:04:11'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '스노우피크 그랜드오프톤 싱글1000 매트');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '스노우피크 리빙쉘 2026 EDITION 텐트', '텐트·타프', 1000000, 7, 'be743fb1071482bd58dc40f8521eebf81.jpg',
 '거실 공간과 잠자는 공간을 한 번에 만드는 2인용 쉘 텐트입니다. 무게는 18kg이며, 앞쪽 출입문을 걷어 올리면 타프처럼 그늘을 만들 수 있습니다. 색상: 브라운(갈색).', '2026-11-30 13:06:59'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name IN ('스노우피크 리빙쉘 2026 EDITION 텐트', '스노우피크 리빙쉘 2026 EDITION 템트'));  -- 예전 이름(템트 오타)으로 이미 있어도 건너뜀

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '노르디스크 아크틱 1400 침낭', '침낭·매트', 890000, 2, 'c6865f1234a00362e9a06961aab585ca.jpg',
 '립스톱 나일론 겉감을 쓴 프리미엄 머미형 침낭입니다. 잘 찢어지지 않는 원단이라 오래 써도 튼튼합니다. 색상: 다크 브라운(짙은 갈색) 겉감 + 오렌지(주황색) 안감.', '2026-12-01 09:48:51'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '노르디스크 아크틱 1400 침낭');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '엑스패드 메가매트 맥스 듀오', '침낭·매트', 640000, 3, 'e94cbf2038eda65386b8edd5b05a943d.jpg',
 '두 사람이 함께 눕는 두툼한 2인용 매트입니다. 매트와 미니 펌프, 수리 키트, 사이드와인더 보관 가방이 함께 들어 있습니다. 색상: 레드(와인색).', '2026-12-01 09:54:21'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '엑스패드 메가매트 맥스 듀오');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '스노우피크 리클라이닝 체어 와이드', '캠핑 가구', 768000, 9, '4ccbcd6856a7418be8967b6f088c16a5.jpg',
 '인체공학에 기반한 4단계 리클라이닝 기능이 있는 와이드 체어입니다. 등받이 각도를 바꿔 가며 편하게 기대어 쉴 수 있습니다. 색상: 브라운(갈색) 쿠션 + 실버 프레임, 나무 팔걸이.', '2026-12-01 09:56:57'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '스노우피크 리클라이닝 체어 와이드');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '소토 필드 테이블 블랙 (ST-630MBK) FIELD HOPPER 경량테이블', '캠핑 가구', 58000, 6, '9853379d0fc58931f22aad61d95bf58d.jpg',
 '알루미늄으로 만든 가벼운 미니 테이블입니다. 크기는 297 x 210 x 78mm이며, 접으면 297 x 110 x 19mm로 작아져 백패킹에 챙기기 좋습니다. 색상: 블랙 상판 + 실버 다리.', '2026-12-01 09:59:10'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '소토 필드 테이블 블랙 (ST-630MBK) FIELD HOPPER 경량테이블');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '노르디스크 롤드 우든 베드', '캠핑 가구', 290000, 0, '8ce942e6b83032e521816e9e8b7c811d.jpg',
 '원목 프레임으로 만든 야전침대입니다. 높이 40cm, 길이 191cm, 너비 65cm라 성인 한 명이 눕기에 넉넉합니다. 색상: 아이보리(밝은 베이지) 천 + 내추럴 원목 프레임.', '2026-12-01 10:02:35'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '노르디스크 롤드 우든 베드');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '헬리녹스 전립투 스토브원 Korean Grill Set', '버너·조리', 840000, 10, '79ef76fc6cadb1f394d79fe0efa28d24.jpg',
 '구이팬, 냄비, 뚜껑이 함께 들어 있는 알루미늄 스토브 세트입니다. 넓은 구이팬에 고기를 굽고 가운데 냄비로 찌개를 끓일 수 있습니다. 색상: 블랙 본체 + 실버 구이팬.', '2026-12-01 10:05:40'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '헬리녹스 전립투 스토브원 Korean Grill Set');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '스노우피크 티탄3P 세트 (STW-001T) 티타늄 포트', '버너·조리', 56000, 87, 'fa878a2464ceb00a3d19ce9b58856e48.jpg',
 '티타늄으로 만든 냄비 3종 세트입니다. 가볍고 녹이 슬지 않아 백패킹에 좋으며, 손잡이를 접어 겹쳐서 작게 넣을 수 있습니다. 색상: 실버(티타늄).', '2026-12-01 10:07:44'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '스노우피크 티탄3P 세트 (STW-001T) 티타늄 포트');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '스노우피크 일본식 더치 오븐 26 (CS-520) 더치 오븐 냄비', '버너·조리', 368000, 5, 'b62010330ae549252763099ad5c99e43.jpg',
 '일본 니가타현 쓰바메산조의 주물 기술로 만든 얇고 가벼운 더치 오븐입니다. 무쇠 냄비라 열이 고르게 퍼져 찜이나 조림 요리에 좋습니다. 색상: 블랙 + 실버 손잡이.', '2026-12-01 10:11:12'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '스노우피크 일본식 더치 오븐 26 (CS-520) 더치 오븐 냄비');

-- 확인용
SELECT productId, name, category, price, stock, image FROM product ORDER BY productId;
