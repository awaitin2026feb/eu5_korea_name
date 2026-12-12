# Phase 8 — 인도네시아·인도양 인명 (2026-12-12)

기준 커밋: 7d371d7ef02b413d56562399e8a416a91d15c67f.

## 범위

00_indonesia.txt, 00_indochina.txt, 00_deccan.txt, cultures.zip 및 역사 인물 정의와 제공된 원본 인명 로컬라이제이션 대조. 34개 언어/방언과 직접 연결된 문화 정의 91개. 필리핀 언어는 6차에서 처리되어 제외. 전체 생성 풀 1337개 고유 키, 역사 인물 65명에서 추출한 풀 밖 개인명 48개를 추가 검토하여 총 1385개. 아체 방언은 참어 공용 풀, 안다만·니코바르는 몬어에서 복제하고 아슬리어와 공유하는 풀, 몰디브는 싱할라어 공용 풀을 사용한다. 이들의 공용 풀은 전체 대상으로 검토했으므로 참·몬·아슬리·싱할라 문화에도 전역 override 영향이 가능하다. 빈 방언 목록은 상위 풀을 포함하여 검토했으나 게임 실행으로 상속 방식은 확인하지 않았다. 뉴기니의 별도 언어 및 중국은 이후 단계로 남긴다.

| 언어/방언 | 직접 목록 고유 키 |
|---|---:|
| javanese_language | 172 |
| balinese_language | 44 |
| madurese_language | 44 |
| sundanese_language | 65 |
| batak_language | 48 |
| bornean_language | 62 |
| rejang_language | 62 |
| dayak_language | 62 |
| kayanic_language | 62 |
| barito_language | 50 |
| sama_language | 50 |
| buginese_language | 66 |
| gorontalo_language | 73 |
| celebic_language | 103 |
| timoric_language | 88 |
| sumba_language | 81 |
| tanimbar_language | 81 |
| aru_language | 81 |
| maluku_language | 81 |
| bomberai_language | 18 |
| halmaheran_language | 99 |
| ternate_language | 51 |
| malay_language | 179 |
| malay_dialect | 0 |
| minangkabau_dialect | 0 |
| iban_dialect | 0 |
| banjarese_dialect | 0 |
| kutai_dialect | 0 |
| lampung_language | 179 |
| cham_language | 82 |
| achenese_dialect | 0 |
| andamanese_language | 77 |
| nicobarese_language | 77 |
| sinhala_language | 213 |

## 작명 및 결과

기존 값은 원칙적으로 보존하되 원사 표기로 두 기존 창작 왕명을 교정했다. 원문에 있는 Raden_Wijaya(土罕必闍耶, 토한필도야), Jayakatwang(哈只葛當, 합지갈당), Kertanegara(哈只葛達那加剌, 합지갈달나가랄)는 역사 기록형(원사 권210/162)을 우선 적용. 참고: https://zh.wikisource.org/zh-hant/元史/卷210 ; https://www.shidianguji.com/zh/book/NGJ8924119990125431003/chapter/1lq0a1pkjte7i . Kassapa(迦葉, 가섭)는 불교 관용 음차. 그 외 신규 후보는 규칙 기반 창작 한자 음차이며 개별 원어 발음과 역사적 실재 표기를 검증한 것은 아니다. 인도네시아의 자음군 및 종성 근사, 접두·접미 음절의 재현에는 한계가 있다. 원본 공유 키와 종교·외래 이름 및 기존 override를 보호했다. 신규 비대상 공용 키 77개는 다른 대상 문화 및 몬·아슬리 문화 등에도 적용될 수 있다. 복합 동적 키 name_dewa.name_emas는 직접 로컬라이제이션이 없어 보류한다. 역사 인물의 가문 키는 지명 충돌 방지를 위해 별도 확대하지 않았다.

전체 처리 상태: {"same":128,"add":1156,"protect":77,"existing":19,"existing_protected":2,"revised":2,"missing":1}. 생성 풀만: {"same":125,"add":1124,"protect":65,"existing":19,"existing_protected":2,"revised":2}. 신규 1156개, 기존 왕명 2개 교정, 그 외 기존 4,423개 키 및 출력 보존. 1542-09-11 세이브는 재해독하지 않고 Phase 4의 집계표에서 대상 언어의 개인명 참조를 대조: {"override":20,"same":1}. 신규 인물도 동일 키 사용 시 반영될 것으로 예상되나 게임 내 확인은 남아 있다. UTF-8 BOM·문법·중복 키 검사 통과(전체 5581개). 전체 바닐라 파일과 충돌, 세이브 호환성 미검증.

## 후속 계획

Phase 9 중국 문화권 한자 독음 전수 검토: 00_china.txt의 중국어족 12개 언어(만다린, 촉, 상, 감, 평, 월, 민, 오, 휘주, 객가, 진, 문언)와 북/남 만다린 방언. 원본 생성 풀의 고유 키 353개(복합 키 포함) 기준, 역사 인물/가문 및 중국어별 동적 표기 추가 대조. 이미 한국식 독음이면 유지하고 한자 원문 및 한국어 공유 키를 보호한다. 중국 내 비한족 언어(묘·이·강·토가·백 등)는 별도 조사하고 필요 시 창작 음차를 구분한다. Phase 10 아메리카·호주·시베리아 및 뉴기니 추가 인명, Phase 11 최종 통합 및 기존 세이브/미래 생성 검증.
