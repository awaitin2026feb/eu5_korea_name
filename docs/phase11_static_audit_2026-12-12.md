# Phase 11-A — 정적 통합 감사 (2026-12-12)

기준 커밋 b771c2fd8a8159bff75bdf7b6b1f05a20e5046c5. 제공된 원본 languages.7z 및 cultures.zip(640개 언어/방언, 2,087개 문화 정의), 인명 참조가 있는 7,775개 역사 인물과 1,286개 가문 정의, 한국어 인명 로컬라이제이션 3종 56,648개 키 및 일본어 한자 표기와 GitHub의 배포 대상 YML 4개를 대조했다. 기존 Phase 2~10의 감사표와 별도로 생성 풀을 재추출했다. 원본 게임과 세이브는 저장소에 복사하지 않았다.

## 결과

- UTF-8 BOM, 헤더, 배포 대상 YML 행 구문, 파일 간 중복 검사 PASS. 이전 14,675개 → 14716개. 신규 41개, 기존 키 3개 수정(그중 사사키는 주석만 수정). 지명 661개 그대로.
- 목표 언어 366개, 고유 생성 키 9772개, 보수적 상위 언어 합집합 기준 언어-키 쌍 34680건. {"all_override":26348,"missing":7,"vanilla":8247,"partial_override":78}. all_override는 모든 구성 요소에 모드 키가 대응하는 정적 추정이고 partial_override는 일부 구성 요소만 대응, vanilla는 제공 원본 키가 존재하나 override가 없음. 실제 엔진의 문화/언어/가문/복합 우선순위 및 상속은 미검증. 앞선 감사표와의 비교에서 미기록이고 모드 미대응인 237건은 Phase 9b에서 제외했던 투르크멘 방언의 상위 터키어 풀. 별도 생성 목록 변경 없음.
- 제공 인명 원본 exact key 12460개는 올바른 인명 파일 분류에 존재. 신규·미제공 키 1595개: {"pool_key_without_supplied_translation":446,"new_dynamic_variant":1149}. 신규 키의 엔진 조회는 증명되지 않으며 전체 바닐라 지명/UI 파일은 제공되지 않아 전체 충돌 검사가 불가능하다.
- 한자 주석과 독음표 길이/음절 대조. 일본 약자, 본음·두음, 迦葉 등 관용음 및 佐々木 반복 표기는 별도 허용. 단일 독음과 다른 사례 2771건은 phase11_reading_review.tsv, 독음표와 허용 예외에 남는 차이 0건. 창작 한자의 원어 발음/의미/고증 전수 확인은 아니다. 중국어 언어별 일본어 한자와 기본 한자 주석의 차이는 Phase 9 기본 한자 우선 정책 유지. 원문 차이 936건 별도 기록.
- 한국어 및 지정 유럽계 언어의 생성 풀에 대한 추정 조회 결과 override 0건. 목표 언어 외 이름 풀 또는 역사 인물과 공유하는 전역 키 533개: 별도 기록. 전체 게임 문화별 UI 및 가문 우선순위 미검증.
- 역사 인물 참조 상태 {"vanilla":435,"random":25,"all_override":3714,"location_dynasty":27,"partial_override":10,"missing":1}. random은 생성 지시값. 지명형 가문 변경 없음. taiping은 제공 인명 파일에 없음/지명 충돌 가능성으로 보류. Baba.name_bahadur는 구성 요소가 존재하며 몽골어 접미만 추가.
- 1542-09-11 세이브 원본 재해독이 아닌 Phase 4 집계표 재대조: 개인명 참조 {"all_override":439,"vanilla":22}. 실제 세이브 로드/출력 미검증.

## 수정

1. kinomoto: 한·일 파일 주석 木之本 채택하여 목지본. 일본어 출력 木本과의 원본 차이도 기록.
2. sasaki_dynasty: 佐々木 → 佐佐木 주석만 정규화. 좌좌목 유지.
3. hso_dynasty 및 전용 남성 생성 풀 35개 보완. Hkan_Hpa는 可法(가법), 가문 思(사), 전체 이름형 Hso_Hkan_Hpa는 思可法(사가법), Hso_Long_Hpa는 思倫發(사륜발). 나머지 33개는 창작 음차. 게임에서 가문/개인명 조립 시 사가 반복되는지 시험 필요. 자료: https://mzzj.yn.gov.cn/html/2002/yunnanlishiminzurenwu_0101/8221.html ; https://www.shidianguji.com/book/CADAL01027941/chapter/1l1wm8t75ip10 ; https://en.wikipedia.org/wiki/Si_Kefa ; https://en.wikipedia.org/wiki/M%C3%B6ng_Mao .
4. Atahualpa·Huascar·Tapa: 원주민 공유 범위 재검토 후 창작 표기. 비대상 원주민 공용 언어에도 변경됨.
5. Lach'n: 원본 YML에 존재하는 아포스트로피 키. 설치 스크립트 인명 검증 문자 집합에 ASCII apostrophe 허용. 지명 검증 유지. Ya'A는 바닐라 야아 유지. O'nias/O'zalik은 제공 인명 번역 부재 및 어원/키 조회 미확인, Sabo/Kanti는 아프리카/인도 공용 키이므로 미변경. 이들 4개 키는 설치판 다른 파일에서 정의될 수 있어 전체 검색 후 판단.
6. name_bahadur.mongolian_language: 八都兒(팔도아), 전역 공용 base 보존. 혼합 복합 이름 조회 시험 대상.

## 남은 검증

제공 자료 기준 Phase 11-A 정적 감사 완료(예외 포함). 전체 설치판 바닐라 미제공으로 전체 게임 충돌 PASS를 선언할 수 없다. Phase 11-B~F에서 설치판 검사, 모드 우선순위, 기존 세이브, 미래 생성, 신규 suffix 및 특수 키, 가문 이름 결합을 검증해야 한다. data/phase11_runtime_test_cases.tsv에 실제 키와 정적 예상 출력 정리. 최종 배포 승인 상태 NOT_RUNTIME_VERIFIED.
