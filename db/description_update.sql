-- =========================================================
-- 상품 설명 형식 통일 (상품 47개 전체)
--   "무엇인지 한 문장 + 특징 1~2문장 + 색상: ..." 형식, 문장 끝은 '~입니다' 체로 맞춘다.
--   상품 이름으로 찾아 바꾸므로 DB마다 상품 번호가 달라도 된다. 여러 번 실행해도 결과가 같다.
-- HeidiSQL에서 campmall DB를 고른 뒤 이 파일을 열고 전체 실행(F9).
--   예전 DB라면 product_sync.sql → product_add.sql 을 먼저 실행한 뒤 이 파일을 실행한다.
-- (seed.sql로 DB를 새로 만들면 이미 들어 있으므로 실행할 필요 없음)
-- =========================================================
SET NAMES utf8mb4;
USE campmall;

-- 상품 이름 오타 수정 (템트 → 텐트)
UPDATE product SET name = '스노우피크 리빙쉘 2026 EDITION 텐트'
WHERE name = '스노우피크 리빙쉘 2026 EDITION 템트';

-- 텐트·타프
UPDATE product SET description = '앞뒤로 큰 출입문이 있는 4~5인용 돔 텐트입니다. 출입문에 메시 창이 있어 바람이 잘 통하고, 가족 캠핑에 알맞은 크기입니다. 색상: 옐로(노란색), 바닥은 네이비.'
WHERE name = '돔 텐트 4~5인';

UPDATE product SET description = '4.4 x 5.6m 크기의 사각(렉타) 타프입니다. 햇빛과 비를 넉넉하게 가려 주며, 폴 2개와 스트링이 함께 들어 있습니다. 색상: 차콜 그레이(짙은 회색).'
WHERE name = '렉타 타프 L';

UPDATE product SET description = '무게 1.6kg의 가벼운 2인용 원터치 텐트입니다. 펼치기만 하면 모양이 잡혀 혼자서도 쉽게 칠 수 있습니다. 색상: 올리브 그린 + 라임(연두색).'
WHERE name = '원터치 텐트 2인';

UPDATE product SET description = '3~5인이 함께 쓰는 돔 텐트입니다. 무게는 11kg이며, 앞쪽으로 처마가 길게 나와 있어 신발이나 짐을 두기 좋습니다. 색상: 아이보리(밝은 베이지), 바닥은 브라운.'
WHERE name = '스노우피크 알파브리즈 (SD-480-IV-US) 돔 텐트';

UPDATE product SET description = '넓은 그늘을 만들어 주는 대형 타프입니다. 무게는 4.4kg이며, 본체와 스토퍼 로프, 수납 케이스, 폴 케이스, 펙 케이스가 함께 들어 있습니다. 색상: 브라운(갈색).'
WHERE name = 'HD타프쉴드메베L (TP-511)';

UPDATE product SET description = '거실 공간과 잠자는 공간을 한 번에 만드는 2인용 쉘 텐트입니다. 무게는 18kg이며, 앞쪽 출입문을 걷어 올리면 타프처럼 그늘을 만들 수 있습니다. 색상: 브라운(갈색).'
WHERE name = '스노우피크 리빙쉘 2026 EDITION 텐트';

UPDATE product SET description = '펜타 타프와 짝을 이루는 1인용 이너 텐트로, 텐트만 단독으로 쳐도 됩니다. 앞문은 세로 지퍼로 나뉘고 메시 창으로 환기가 잘 되며, 레인 커버와 두랄루민 팩 6개가 들어 있습니다. 타프 폴은 별매입니다. 색상: 아이보리(밝은 베이지).'
WHERE name = '스노우피크 펜타이즈 아이보리 (SDI-001-IV-US) 솔캠 타프 텐트';

UPDATE product SET description = '백컨트리 스키·설피 산행을 위해 만든 1인용 4계절 경량 텐트입니다. 최소 무게는 약 1.37kg이며, 이스턴 사이클론 폴 1개로 빠르게 세우는 자립형입니다. 색상: 오렌지(주황색).'
WHERE name = 'MSR 어세스 1';

UPDATE product SET description = '3.5 사이즈 사각(렉타) 타프입니다. 그늘이 넓어 솔로·듀오 캠핑의 리빙 공간으로 쓰기 좋습니다. 타프 폴은 따로 구매해야 합니다. 색상: 코요테 탄(카키 브라운).'
WHERE name = '헬리녹스 택티컬 렉타 3.5 코요테탄 (타프폴 별매)';

-- 침낭·매트
UPDATE product SET description = '몸에 꼭 맞는 머미형 침낭입니다. 쾌적 온도 -10℃로 늦가을부터 겨울 캠핑까지 쓸 수 있으며, 압축 주머니가 함께 들어 있습니다. 색상: 네이비(남색).'
WHERE name = '별밤공방 머미형 동계 침낭';

UPDATE product SET description = '밸브만 열면 스스로 공기가 차는 두께 5cm 매트입니다. 바닥의 냉기와 울퉁불퉁함을 잘 막아 주며, 옆 매트와 연결할 수 있는 단추가 달려 있습니다. 색상: 샌드 베이지.'
WHERE name = '별밤공방 자충 매트 5cm';

UPDATE product SET description = '바람을 넣을 필요 없이 병풍처럼 펼치기만 하면 되는 발포 매트입니다. 가볍고 튼튼해서 피크닉 방석으로도 좋습니다. 색상: 옐로(노란색).'
WHERE name = '들풀 접이식 발포 매트';

UPDATE product SET description = '이불과 매트가 한 세트로 된 1인용 침구입니다. 이불은 1,100 x 1,800mm, 매트는 770 x 1,980mm라 성인 한 명이 넉넉하게 누울 수 있습니다. 색상: 레드(빨간색) 이불 + 브라운 그레이 매트.'
WHERE name = '스노우피크 그랜드오프톤 싱글1000 매트';

UPDATE product SET description = '립스톱 나일론 겉감을 쓴 프리미엄 머미형 침낭입니다. 잘 찢어지지 않는 원단이라 오래 써도 튼튼합니다. 색상: 다크 브라운(짙은 갈색) 겉감 + 오렌지(주황색) 안감.'
WHERE name = '노르디스크 아크틱 1400 침낭';

UPDATE product SET description = '두 사람이 함께 눕는 두툼한 2인용 매트입니다. 매트와 미니 펌프, 수리 키트, 사이드와인더 보관 가방이 함께 들어 있습니다. 색상: 레드(와인색).'
WHERE name = '엑스패드 메가매트 맥스 듀오';

UPDATE product SET description = '850필 구스다운을 채운 머미형 동계 침낭입니다. 쾌적 -10℃ / 한계 -20℃ / 극한 -40℃이며, M 사이즈 무게는 약 1.36kg입니다. 색상: 다크 올리브(짙은 카키) 겉감 + 머스터드 옐로 안감.'
WHERE name = '엑스패드 울트라 -20˚ M (극한온도 -40˚) 겨울 침낭';

UPDATE product SET description = '겉감과 안감 모두 유기농 면으로 만든 사각형 침낭입니다. 안쪽은 부드러운 체크 플란넬이며, 둘레 전체가 지퍼라 이불처럼 펼치거나 두 개를 이어 2인용으로 쓸 수 있습니다. 색상: 브라운(갈색) + 체크무늬 안감.'
WHERE name = '노르디스크 아몬드 (Almond) 침낭';

UPDATE product SET description = '보온 솜과 반사 필름을 넣은 머미형 에어 매트입니다. R값이 6 이상으로 높아 영하 캠핑에도 쓸 수 있으며, 바람을 넣는 펌프백이 함께 들어 있습니다. 색상: 라임 그린(연두색).'
WHERE name = '엑스패드 울트라 6.5R 머미 (MW/LW) 매트 캠핑 백패킹';

-- 캠핑 가구
UPDATE product SET description = '등받이가 높아 기대어 쉬기 좋은 접이식 의자입니다. 알루미늄 프레임이라 2.1kg으로 가볍고, 컵 홀더가 달려 있습니다. 색상: 샌드 베이지 천 + 블랙 프레임, 나무 팔걸이.'
WHERE name = '하루캠프 릴렉스 체어';

UPDATE product SET description = '상판을 돌돌 말아 작게 접는 알루미늄 테이블입니다. 4인 가족 식탁으로 쓰기 좋은 크기(90 x 60cm)이며, 높이를 두 단계로 바꿀 수 있습니다. 색상: 다크 그레이(짙은 회색) 상판 + 블랙 다리.'
WHERE name = '하루캠프 알루미늄 롤 테이블';

UPDATE product SET description = '바닥에서 몸을 띄워 습기와 냉기를 막아 주는 야전침대입니다. 최대 하중은 120kg이며, 접으면 가방 하나 크기로 줄어듭니다. 색상: 블랙(검정).'
WHERE name = '하루캠프 경량 야전침대';

UPDATE product SET description = '인체공학에 기반한 4단계 리클라이닝 기능이 있는 와이드 체어입니다. 등받이 각도를 바꿔 가며 편하게 기대어 쉴 수 있습니다. 색상: 브라운(갈색) 쿠션 + 실버 프레임, 나무 팔걸이.'
WHERE name = '스노우피크 리클라이닝 체어 와이드';

UPDATE product SET description = '알루미늄으로 만든 가벼운 미니 테이블입니다. 크기는 297 x 210 x 78mm이며, 접으면 297 x 110 x 19mm로 작아져 백패킹에 챙기기 좋습니다. 색상: 블랙 상판 + 실버 다리.'
WHERE name = '소토 필드 테이블 블랙 (ST-630MBK) FIELD HOPPER 경량테이블';

UPDATE product SET description = '원목 프레임으로 만든 야전침대입니다. 높이 40cm, 길이 191cm, 너비 65cm라 성인 한 명이 눕기에 넉넉합니다. 색상: 아이보리(밝은 베이지) 천 + 내추럴 원목 프레임.'
WHERE name = '노르디스크 롤드 우든 베드';

UPDATE product SET description = '바닥에 놓고 앉는 원형 그라운드 쿠션입니다. 접어서 들고 다니기 쉽고, 좌식 캠핑이나 집에서 보조 의자로 쓰기 좋습니다. 색상: 그레이(회색).'
WHERE name = '스노우피크 라운지쿠션 그레이';

UPDATE product SET description = '등받이가 높아 머리까지 기댈 수 있는 하이백 경량 체어입니다. 알루미늄 폴 프레임이라 접으면 작게 수납됩니다. 색상: 블랙·차콜 타이거 카모 무늬 + 블랙 프레임.'
WHERE name = '헬리녹스 선셋체어 엑스레이 타이거 카모';

UPDATE product SET description = '상판 두 장을 펼치면 안쪽에서 다리가 함께 펴지는 원액션 구조의 긴 테이블입니다. 상판은 대나무 집성이며, 크기는 121.5×66×72cm, 무게는 7.6kg입니다. 색상: 내추럴 대나무(밝은 베이지) 상판 + 블랙 다리.'
WHERE name = '스노우피크 원액션테이블 롱 라이트 Light Bamboo (LV-015TL) 캠핑 테이블';

-- 버너·조리
UPDATE product SET description = '불구멍이 두 개라 찌개와 고기를 한 번에 할 수 있는 가스 스토브입니다. 바람막이와 점화 장치가 달려 있습니다. 색상: 블랙 + 실버 상판.'
WHERE name = '모닥 투버너 가스 스토브';

UPDATE product SET description = '냄비 2개, 프라이팬 1개, 그릇 4개가 하나로 포개지는 4인용 코펠 세트입니다. 스테인리스라 오래 써도 튼튼합니다. 색상: 실버(스테인리스).'
WHERE name = '모닥 스테인리스 코펠 세트 4인';

UPDATE product SET description = '고기, 볶음밥, 계란 요리까지 한 판에 굽는 33cm 무쇠 그리들입니다. 처음 쓰기 전에 기름을 얇게 발라 길들인 뒤 사용하시기 바랍니다. 색상: 블랙.'
WHERE name = '모닥 무쇠 그리들 팬 33cm';

UPDATE product SET description = '구이팬, 냄비, 뚜껑이 함께 들어 있는 알루미늄 스토브 세트입니다. 넓은 구이팬에 고기를 굽고 가운데 냄비로 찌개를 끓일 수 있습니다. 색상: 블랙 본체 + 실버 구이팬.'
WHERE name = '헬리녹스 전립투 스토브원 Korean Grill Set';

UPDATE product SET description = '티타늄으로 만든 냄비 3종 세트입니다. 가볍고 녹이 슬지 않아 백패킹에 좋으며, 손잡이를 접어 겹쳐서 작게 넣을 수 있습니다. 색상: 실버(티타늄).'
WHERE name = '스노우피크 티탄3P 세트 (STW-001T) 티타늄 포트';

UPDATE product SET description = '일본 니가타현 쓰바메산조의 주물 기술로 만든 얇고 가벼운 더치 오븐입니다. 무쇠 냄비라 열이 고르게 퍼져 찜이나 조림 요리에 좋습니다. 색상: 블랙 + 실버 손잡이.'
WHERE name = '스노우피크 일본식 더치 오븐 26 (CS-520) 더치 오븐 냄비';

UPDATE product SET description = '화목난로 연통에 둘러 화상과 텐트 원단 손상을 막아 주는 타공 연통가드입니다. 녹에 강한 304 스테인리스로 만들었습니다. 색상: 실버(스테인리스).'
WHERE name = 'A34 연통가드 304 스테인리스 (화목난로용)';

UPDATE product SET description = '부탄가스 캔에 끼워 쓰는 고화력 토치입니다. 버튼 한 번으로 자동 점화되고 육각 우드 손잡이라 잡기 편하며, 숯이나 장작에 불을 붙일 때 좋습니다. 색상: 실버 + 브라운 우드 손잡이.'
WHERE name = '원터치 자동점화 헥사 우드 고화력 토치 어댑터 세트';

UPDATE product SET description = '절반은 철망, 절반은 철판 상판으로 된 접이식 받침대입니다. 버너나 냄비를 올려 두거나 작은 미니 테이블로 쓸 수 있습니다. 색상: 블랙.'
WHERE name = '조저실 오덕 받침대 미니테이블';

UPDATE product SET description = '버너 둘레에 세우는 원형 바람막이입니다. 바람에 불꽃이 흔들리지 않게 막아 화력을 지켜 주며, 접어서 전용 파우치에 넣어 다닐 수 있습니다. 색상: 실버(스테인리스), 파우치는 베이지.'
WHERE name = '캠핑문 ST-132 원형 304 스테인리스 스토브 바람막이';

UPDATE product SET description = '다리를 접었다 펴는 스테인리스 미니 그릴 겸 버너 받침대입니다. 화로 위에 올려 굽거나 버너·냄비 받침으로 쓰며, 수납 가방이 함께 들어 있습니다. 색상: 실버(스테인리스), 가방은 브라운.'
WHERE name = '캠핑문 미니 버너받침대 그릴 MS-1011';

UPDATE product SET description = '토치에 연결해 식빵이나 마시멜로를 굽는 토스터입니다. 작고 가벼워 아침 캠핑 메뉴용으로 챙기기 좋습니다. 토치와 가스는 별매입니다. 색상: 실버.'
WHERE name = '캠핑문 토치용 토스트기 ST-076';

-- 랜턴·조명
UPDATE product SET description = '밝기를 3단계로 바꿀 수 있는 충전식 LED 랜턴입니다. 한 번 충전하면 약한 밝기로 20시간까지 켜지며, USB-C로 충전합니다. 색상: 올리브 그린 + 나무 받침.'
WHERE name = '노을빛 충전식 LED 랜턴';

UPDATE product SET description = '은은한 불빛이 분위기를 살려 주는 오일 랜턴입니다. 심지 높이로 밝기를 조절하고, 고리가 있어 타프 폴에 걸 수 있습니다. 색상: 코퍼(구리색).'
WHERE name = '노을빛 클래식 오일 랜턴';

UPDATE product SET description = '양손을 자유롭게 쓸 수 있는 헤드랜턴입니다. 400루멘 밝기에 빨간 불 모드가 있어 밤에 텐트 안에서도 눈이 부시지 않습니다. 색상: 그레이 밴드 + 블랙 본체.'
WHERE name = '노을빛 헤드랜턴 400루멘';

UPDATE product SET description = '다이아몬드 모양 금속 갓이 달린 LED 줄 조명입니다. 텐트나 타프 안에 걸면 아늑한 분위기를 만들어 줍니다. 색상: 로즈 골드(구리색) 갓 + 따뜻한 노란빛.'
WHERE name = 'LED 무드등 트리장식등';

UPDATE product SET description = '고강도 플라스틱 손잡이와 경량 알루미늄 폴로 된 조립식 랜턴 거치대입니다. 폴을 이어 원하는 높이로 세우고 랜턴을 걸 수 있습니다. 색상: 블랙.'
WHERE name = '랜턴걸이 고리 거치대';

UPDATE product SET description = '테이블에 세우는 랜턴 폴과 S자 고리 세트입니다. 랜턴은 맨 위에, 컵이나 조리도구는 고리에 걸어 정리할 수 있습니다. 색상: 블랙.'
WHERE name = '랜턴걸이 테이블 행어 고리 풀세트';

UPDATE product SET description = '테이블 모서리나 폴에 걸어 쓰는 금속 랜턴 고리입니다. 작고 가벼워 하나쯤 챙겨 두면 편합니다. 색상: 블랙 + 실버.'
WHERE name = '랜턴걸이';

UPDATE product SET description = '삼각대 다리로 바닥 어디에나 세우는 랜턴 스탠드입니다. 높이를 조절하고 위쪽 고리에 랜턴을 걸 수 있습니다. 색상: 블랙.'
WHERE name = '삼각대 랜턴걸이';

-- 확인용
SELECT productId, name, description FROM product ORDER BY productId;
