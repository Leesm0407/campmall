-- 상품 20개 추가 (텐트·타프 3, 침낭·매트 3, 캠핑 가구 3, 버너·조리 6, 랜턴·조명 5)
-- 이미 schema.sql + seed.sql 로 만든 DB에 실행한다. (seed.sql 을 새로 실행했다면 이미 들어 있으므로 실행하지 않아도 됨)
-- 같은 이름의 상품이 이미 있으면 건너뛰므로 여러 번 실행해도 중복으로 들어가지 않는다.
-- 사진 파일은 WebContents/images/products 폴더에 있다.
SET NAMES utf8mb4;
USE campmall;

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '스노우피크 펜타이즈 아이보리 (SDI-001-IV-US) 솔캠 타프 텐트', '텐트·타프', 429000, 8, 'tent-pentaease.jpg',
 '펜타 타프와 짝을 이루는 1인용 이너 텐트로, 텐트만 단독으로 쳐도 됩니다. 앞문은 세로 지퍼로 나뉘고 메시 창으로 환기가 잘 되며, 레인 커버와 두랄루민 팩 6개가 들어 있습니다. 타프 폴은 별매입니다. 색상: 아이보리(밝은 베이지).', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '스노우피크 펜타이즈 아이보리 (SDI-001-IV-US) 솔캠 타프 텐트');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT 'MSR 어세스 1', '텐트·타프', 980000, 4, 'tent-msr-access1.jpg',
 '백컨트리 스키·설피 산행을 위해 만든 1인용 4계절 경량 텐트입니다. 최소 무게는 약 1.37kg이며, 이스턴 사이클론 폴 1개로 빠르게 세우는 자립형입니다. 색상: 오렌지(주황색).', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = 'MSR 어세스 1');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '헬리녹스 택티컬 렉타 3.5 코요테탄 (타프폴 별매)', '텐트·타프', 320000, 6, 'tarp-helinox-recta.jpg',
 '3.5 사이즈 사각(렉타) 타프입니다. 그늘이 넓어 솔로·듀오 캠핑의 리빙 공간으로 쓰기 좋습니다. 타프 폴은 따로 구매해야 합니다. 색상: 코요테 탄(카키 브라운).', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '헬리녹스 택티컬 렉타 3.5 코요테탄 (타프폴 별매)');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '엑스패드 울트라 -20˚ M (극한온도 -40˚) 겨울 침낭', '침낭·매트', 1090000, 3, 'bag-exped-ultra20.jpg',
 '850필 구스다운을 채운 머미형 동계 침낭입니다. 쾌적 -10℃ / 한계 -20℃ / 극한 -40℃이며, M 사이즈 무게는 약 1.36kg입니다. 색상: 다크 올리브(짙은 카키) 겉감 + 머스터드 옐로 안감.', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '엑스패드 울트라 -20˚ M (극한온도 -40˚) 겨울 침낭');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '노르디스크 아몬드 (Almond) 침낭', '침낭·매트', 169000, 10, 'bag-nordisk-almond.jpg',
 '겉감과 안감 모두 유기농 면으로 만든 사각형 침낭입니다. 안쪽은 부드러운 체크 플란넬이며, 둘레 전체가 지퍼라 이불처럼 펼치거나 두 개를 이어 2인용으로 쓸 수 있습니다. 색상: 브라운(갈색) + 체크무늬 안감.', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '노르디스크 아몬드 (Almond) 침낭');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '엑스패드 울트라 6.5R 머미 (MW/LW) 매트 캠핑 백패킹', '침낭·매트', 289000, 7, 'mat-exped-ultra65r.jpg',
 '보온 솜과 반사 필름을 넣은 머미형 에어 매트입니다. R값이 6 이상으로 높아 영하 캠핑에도 쓸 수 있으며, 바람을 넣는 펌프백이 함께 들어 있습니다. 색상: 라임 그린(연두색).', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '엑스패드 울트라 6.5R 머미 (MW/LW) 매트 캠핑 백패킹');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '스노우피크 라운지쿠션 그레이', '캠핑 가구', 98000, 15, 'cushion-snowpeak-lounge.jpg',
 '바닥에 놓고 앉는 원형 그라운드 쿠션입니다. 접어서 들고 다니기 쉽고, 좌식 캠핑이나 집에서 보조 의자로 쓰기 좋습니다. 색상: 그레이(회색).', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '스노우피크 라운지쿠션 그레이');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '헬리녹스 선셋체어 엑스레이 타이거 카모', '캠핑 가구', 219000, 9, 'chair-helinox-sunset.jpg',
 '등받이가 높아 머리까지 기댈 수 있는 하이백 경량 체어입니다. 알루미늄 폴 프레임이라 접으면 작게 수납됩니다. 색상: 블랙·차콜 타이거 카모 무늬 + 블랙 프레임.', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '헬리녹스 선셋체어 엑스레이 타이거 카모');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '스노우피크 원액션테이블 롱 라이트 Light Bamboo (LV-015TL) 캠핑 테이블', '캠핑 가구', 649000, 5, 'table-snowpeak-oneaction.jpg',
 '상판 두 장을 펼치면 안쪽에서 다리가 함께 펴지는 원액션 구조의 긴 테이블입니다. 상판은 대나무 집성이며, 크기는 121.5×66×72cm, 무게는 7.6kg입니다. 색상: 내추럴 대나무(밝은 베이지) 상판 + 블랙 다리.', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '스노우피크 원액션테이블 롱 라이트 Light Bamboo (LV-015TL) 캠핑 테이블');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT 'A34 연통가드 304 스테인리스 (화목난로용)', '버너·조리', 25000, 20, 'acc-pipe-guard.jpg',
 '화목난로 연통에 둘러 화상과 텐트 원단 손상을 막아 주는 타공 연통가드입니다. 녹에 강한 304 스테인리스로 만들었습니다. 색상: 실버(스테인리스).', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = 'A34 연통가드 304 스테인리스 (화목난로용)');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '원터치 자동점화 헥사 우드 고화력 토치 어댑터 세트', '버너·조리', 15000, 30, 'acc-torch-adapter.jpg',
 '부탄가스 캔에 끼워 쓰는 고화력 토치입니다. 버튼 한 번으로 자동 점화되고 육각 우드 손잡이라 잡기 편하며, 숯이나 장작에 불을 붙일 때 좋습니다. 색상: 실버 + 브라운 우드 손잡이.', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '원터치 자동점화 헥사 우드 고화력 토치 어댑터 세트');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '조저실 오덕 받침대 미니테이블', '버너·조리', 39000, 12, 'acc-odeok-stand.jpg',
 '절반은 철망, 절반은 철판 상판으로 된 접이식 받침대입니다. 버너나 냄비를 올려 두거나 작은 미니 테이블로 쓸 수 있습니다. 색상: 블랙.', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '조저실 오덕 받침대 미니테이블');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '캠핑문 ST-132 원형 304 스테인리스 스토브 바람막이', '버너·조리', 19000, 25, 'acc-windscreen.jpg',
 '버너 둘레에 세우는 원형 바람막이입니다. 바람에 불꽃이 흔들리지 않게 막아 화력을 지켜 주며, 접어서 전용 파우치에 넣어 다닐 수 있습니다. 색상: 실버(스테인리스), 파우치는 베이지.', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '캠핑문 ST-132 원형 304 스테인리스 스토브 바람막이');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '캠핑문 미니 버너받침대 그릴 MS-1011', '버너·조리', 22000, 18, 'acc-burner-grill.jpg',
 '다리를 접었다 펴는 스테인리스 미니 그릴 겸 버너 받침대입니다. 화로 위에 올려 굽거나 버너·냄비 받침으로 쓰며, 수납 가방이 함께 들어 있습니다. 색상: 실버(스테인리스), 가방은 브라운.', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '캠핑문 미니 버너받침대 그릴 MS-1011');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '캠핑문 토치용 토스트기 ST-076', '버너·조리', 18000, 15, 'acc-torch-toaster.jpg',
 '토치에 연결해 식빵이나 마시멜로를 굽는 토스터입니다. 작고 가벼워 아침 캠핑 메뉴용으로 챙기기 좋습니다. 토치와 가스는 별매입니다. 색상: 실버.', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '캠핑문 토치용 토스트기 ST-076');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT 'LED 무드등 트리장식등', '랜턴·조명', 23000, 20, 'light-led-string.jpg',
 '다이아몬드 모양 금속 갓이 달린 LED 줄 조명입니다. 텐트나 타프 안에 걸면 아늑한 분위기를 만들어 줍니다. 색상: 로즈 골드(구리색) 갓 + 따뜻한 노란빛.', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = 'LED 무드등 트리장식등');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '랜턴걸이 고리 거치대', '랜턴·조명', 12000, 25, 'lantern-hook-stand.jpg',
 '고강도 플라스틱 손잡이와 경량 알루미늄 폴로 된 조립식 랜턴 거치대입니다. 폴을 이어 원하는 높이로 세우고 랜턴을 걸 수 있습니다. 색상: 블랙.', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '랜턴걸이 고리 거치대');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '랜턴걸이 테이블 행어 고리 풀세트', '랜턴·조명', 17000, 14, 'lantern-table-hanger.jpg',
 '테이블에 세우는 랜턴 폴과 S자 고리 세트입니다. 랜턴은 맨 위에, 컵이나 조리도구는 고리에 걸어 정리할 수 있습니다. 색상: 블랙.', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '랜턴걸이 테이블 행어 고리 풀세트');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '랜턴걸이', '랜턴·조명', 9000, 40, 'lantern-hook.jpg',
 '테이블 모서리나 폴에 걸어 쓰는 금속 랜턴 고리입니다. 작고 가벼워 하나쯤 챙겨 두면 편합니다. 색상: 블랙 + 실버.', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '랜턴걸이');

INSERT INTO product (name, category, price, stock, image, description, registerTime)
SELECT '삼각대 랜턴걸이', '랜턴·조명', 29000, 10, 'lantern-tripod.jpg',
 '삼각대 다리로 바닥 어디에나 세우는 랜턴 스탠드입니다. 높이를 조절하고 위쪽 고리에 랜턴을 걸 수 있습니다. 색상: 블랙.', NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM product WHERE name = '삼각대 랜턴걸이');

-- 확인용
SELECT productId, name, category, price, stock, image FROM product ORDER BY productId;
