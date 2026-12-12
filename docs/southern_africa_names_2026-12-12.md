# Phase 7 — 마다가스카르·남아프리카 인명 전체 변환 (2026-12-12)

기준 커밋: 304e8ecbdeec3a30452f1d873971f92cecdc983a.

## 범위와 결과

첨부된 languages.7z의 00_east_africa.txt 및 00_south_africa.txt, cultures.zip, 05_characters.txt와 한글 인명 로컬라이제이션 3종을 대조했다. 9개 언어/방언과 직접 연결된 문화 정의 50개를 범위로 삼았다. 남성·여성·가문·lowborn의 원본 키를 합쳐 중복 제거 후 844개를 검토했다. 응구니·소토 방언의 독자 이름 풀은 비어 있어 상위 sintu_language의 66개를 포함했다. 쇼나 방언은 자체 목록 207개와 상위 목록을 함께 검토했다. 실제 게임의 상속 선택 방식은 미검증이다.

| 언어/방언 | 직접 목록 고유 키 |
|---|---:|
| malagasy_language | 486 |
| swahili_language | 75 |
| sintu_language | 66 |
| shona_dialect | 207 |
| nguni_dialect | 0 |
| sotho_dialect | 0 |
| khoe_language | 28 |
| kxa_language | 16 |
| tuu_language | 20 |

신규 623개, 기존 override 37개와 공유 키 기존 override 3개 유지, 바닐라 동일 133개, 신규 공유/외래 이름 보호 48개. 신규 중 다른 아프리카 언어와 공유하는 키 55개는 전역 적용될 수 있다. 비대상 문화권에 공유되는 기존 override 3개는 이전 작업의 출력 보존을 위해 유지했다. 서구/아랍계 공용 이름은 새로 변경하지 않았다. 원본 게임의 역사 인물 정의에서 해당 문화 ID 직접 참조는 발견하지 못했다. 신규 키는 모두 제공된 원본 인명 로컬라이제이션에 존재하며 원본의 파일 분류를 유지했다. 기존 3,802개 로컬라이제이션 키는 변경하지 않았다.

## 작명 기준

신규 표기는 실제 고려 시대의 기록이 아닌 창작 음차다. 말라가시어 o=/u/, y=/i/, tr/dr 등 발음 및 반복 형태를 참고해 규칙 기반 초안을 생성했다. 이전 단계에서 선정한 인명의 출력은 그대로 두었다. 표준 발음의 개인별 검증은 하지 않았고, 일부 자음군·클릭음은 한자로 정확히 옮길 수 없어 근사음으로 단순화했다. 한자 후보와 출력 한글의 음을 로컬 한자 독음 테이블과 대조했으며, 金의 금 독음 및 두음/어중 차이는 별도 허용했다. 모드 설정상의 창작 표기이며 사료 확인이 끝난 역사적 이름으로 간주하지 않는다.

참고: Malagasy phonology: https://www.cambridge.org/core/journals/phonology/article/phonological-reanalysis-is-guided-by-markedness-the-case-of-malagasy-weak-stems/6C047976DA1C5DFB93580F6437F48662 ; Kikusawa, Malagasy, Encyclopedia of Language & Linguistics (2006), https://www.sciencedirect.com/topics/social-sciences/indonesian ; Nguni click phonology, https://www.benjamins.com/catalog/dia.19061.gun .

## 세이브 및 검증

Phase 4의 1542-09-11 세이브 집계표를 재대조했다(이번에는 원본 바이너리를 새로 해독하지 않음). 대상 개인명 참조 40명: {"override":37,"same":3}. 지명형 가문, 사용자 지정 문자열, 종교계 공용 이름은 기존 예외를 유지한다. 이름 풀 자체와 세이브는 수정하지 않는다. 새 인물도 동일 키 사용 시 적용되는 방식이다. BOM·헤더·문법 및 전체 4425개 키 중복 검사를 통과했다. 전체 바닐라 UI/지명 파일과의 충돌, 실제 인게임과 세이브 호환성은 미검증이다.

## 결과물

- data/southern_africa_names_audit.tsv: 전체 844개 검토 기록.
- data/southern_africa_names_revision.tsv: 신규 623개.
- data/southern_africa_shared_keys.tsv: 공유·보호 키.
- data/southern_africa_save_coverage.tsv: 기존 세이브 집계 재대조.
