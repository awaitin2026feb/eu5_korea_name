# eu5_korea_name

Europa Universalis V의 고려 및 한국어권 국가를 위한 동적 지명 및 고려식 인명 모드.

대상 버전: EU5 1.4.9 Río Salado / 한국어.

> **1.4.10 시험 결과 · 조건부 사용 가능**
> 기존 모드 26개를 뺀 상태에서 1.4.9 캠페인 복사본을 불러오자 게임이 종료됐다. 기존 캠페인은 저장 당시 모드 구성을 복원한 뒤 복사본으로 먼저 확인한다. [Phase 11-B~E 검증 보고서](PHASE_11_RUNTIME_VALIDATION.md)

## 구현

기존 `rename_location` 자동 개명 대신 게임의 언어별 동적 지명을 사용한다.

```yaml
l_korean:
 shenyang.korean_language: "심양"
 haizhou_liaoyang.korean_language: "해주"
 namgyeong.korean_language: "한양부"
```

게임용 파일은 `main_menu/localization/korean/location_names/goryeo_dynamic_names_l_korean.yml` (UTF-8 BOM)이다. 게임의 지점 이름 언어 설정은 '소유국'을 기준으로 한다. 고려뿐 아니라 한국어를 사용하는 국가에도 적용된다. 동적 지명 파일은 한국어 접미 키만 추가한다. 다만 인명 파일이 지명과 공유하는 기본 키를 덮어써 아시카가 소유 지점 5곳의 이름도 바뀌었다. [지명 비교표](data/phase11_runtime_locations.tsv)에서 확인할 수 있다. 배포물에는 자동 개명 스크립트와 시험용 GUI가 없다.

## 지명 데이터

사용자가 제공한 `eu5_goryeo_names_707(1).zip`의 CSV 및 YML을 대조하여 707개의 ID와 명칭을 확보했다. 중복 ID와 두 파일의 명칭 불일치는 없었다.

| 구분 | 수 | 처리 |
| --- | ---: | --- |
| 기존 변경 명칭 | 595 | 동적 지명 파일에 반영 |
| 비한반도 동일·보류 지명 개정 | 66 | 동적 지명 파일에 반영 |
| 기존 명칭과 동일 (한반도) | 8 | 추가 키 없음 |
| 개명 보류 (한반도) | 4 | 추가 키 없음 |
| 원본 CSV의 바닐라 한국어 공란 | 34 | 별도 보류 |
| 합계 | 707 | 전체 명칭 데이터 보존 |

- `data/goryeo_names_707.yml`: 현재 ID·명칭 707개를 정규화한 참조용 파일. 게임에 설치하지 않는다.
- `data/location_status.tsv`: 지점별 적용 상태 (changed, revised, same, hold, blank).
- 첨부 ZIP의 상세 연구 CSV, 변경 이력 및 원본 README는 이 커밋에 포함하지 않았다.

## 2026-11-29 개정

비한반도 동일·보류 지점 66곳을 추가 개명했다. 일본 14곳, 만주·연해주·남사할린 37곳, 대만 15곳. 한반도 12곳의 이름은 유지하고 공란 34곳은 이번 개정 범위에서 제외했다. [개별 개정 내역](data/revision_2026-11-29.tsv)과 [사료 및 창작 기준](docs/naming_revision_2026-11-29.md)을 참고한다. 창작명과 후대 기록의 독음은 중세 실재 지명과 구별한다.

## 개발 현황

| 작업 | 상태 |
| --- | --- |
| 동적 지명 방식 시험 (심양·남경) | 완료 (이전 로컬 시험 보고) |
| 바닐라 이벤트 개명 보존 (한성) | 완료 (이전 로컬 시험 보고) |
| 707개 명칭 대조 및 중복 검수 | 완료 |
| 661개 동적 지명 정의 저장소 반영 | 완료 |
| 비한국어권 초기 표시명 별도 검증 | 생략 |
| 플레이어 수동 개명 보존 별도 검증 | 생략 |
| 실시간 지명 갱신 별도 검증 | 생략 |
| 1.4.9 설치본 ID 및 바닐라 키 충돌 대조 | 707개 ID 확인, 배포 키 661개 중 충돌 0개 |
| 정식 로컬 모드 설치 | 완료 |
| 최종 인게임 검수 | 사용자 확인 예정 |

소유권 이전 직후 표시가 지연되고 재로드 뒤 갱신된 사례가 있다. 기존 이벤트 이름은 시험에서 동적 지명보다 우선했다. 생략된 항목을 검증 완료로 간주하지 않는다.

## 설치 및 검수

Windows에서 저장소를 복제한 뒤 저장소 폴더의 PowerShell에서 `.\install.ps1`을 실행한다. 문서 폴더 아래 EU5 사용자 모드 경로에 `eu5_korea_name`을 만들고 메타데이터와 게임용 YML 4개를 설치한다. 별도 사용자 경로는 `-ModDirectory`로 지정한다. 이전 본 모드나 복원 시험용 모드가 있으면 백업한 뒤 모드 폴더 밖으로 옮긴다.

게임의 모드 관리에서 사용할 플레이세트에 **고려식 지명**을 추가하고 지점 이름 언어를 **소유국**으로 설정한다. 이후 지명 및 인명 업데이트는 게임을 종료한 상태에서 저장소 폴더에서 `git pull --ff-only origin main`이 성공한 뒤 `.\install.ps1`을 실행한다. 재설치는 기존 모드 ID와 메타데이터를 유지하고 지정된 지명·인명 YML만 추가 또는 교체하므로 플레이세트 등록이 유지된다. 게임 실행 중에는 설치하지 않는다.

바닐라 게임 파일, 개인 환경 정보 및 세이브를 커밋하지 않는다.

## 2026-12-12 고려식 인명 1차

기존 모드에 한국어 인명 로컬라이제이션 2,266개를 추가한다. 별도 독립 모드, 개명 이벤트, 인물·가문 ID 수정, 세이브 편집은 사용하지 않는다. 지정 인명 키는 인물의 소속 국가에 관계없이 고려식으로 표시된다. 기존 지명은 변경하지 않는다.

| 파일 (main_menu/localization/korean/replace/) | 키 수 |
| --- | ---: |
| goryeo_character_names_l_korean.yml | 598 |
| goryeo_character_names_dynamic_l_korean.yml | 1472 |
| goryeo_dynasty_names_l_korean.yml | 196 |
| 합계 | 2266 |

한자 기반 2,200개, 비한자권 창작 음차 66개. 일본·여진·유구 등의 1차 변환과 해외 문화권 일부를 포함한다. 전체 문화권 인명 변환이나 개별 고증이 완료된 것은 아니다. [1차 작업 설명](docs/character_names_phase1.txt), [문화권별 작업 현황](data/character_names_scope_phase1.tsv) 참고.

기존 1542년 세이브 호환을 목표로 하지만 실제 게임에서의 표시, 저장·재로드는 미검증이다. 원본 세이브가 아닌 복사본으로 시험한다. 설치 스크립트는 배포 YML의 UTF-8 BOM, 헤더, 구문 및 전체 중복 키를 검사한 후 기존 모드에 설치한다. 원본 게임 디렉터리는 수정하지 않는다.

## 2026-12-12 고려식 인명 2차 — 일본·여진·유구

제공된 언어·문화·역사 인물·가문 정의와 한일 인명 로컬라이제이션을 전수 대조했다. 원본 및 지역별 구형 직접 인명 키의 감사 대상은 2,317행이다. 배포 인명 키는 2,266개에서 **2,404개**로 늘었다(신규 139, 수정 79, 기본 복원 1). 지명 파일 661개와 비대상 문화권의 기존 66개 인명 변경은 유지한다.

| 게임용 인명 파일 | 현재 키 수 |
| --- | ---: |
| goryeo_character_names_l_korean.yml | 725 |
| goryeo_character_names_dynamic_l_korean.yml | 1483 |
| goryeo_dynasty_names_l_korean.yml | 196 |
| 합계 | 2404 |

[개정 보고서](docs/east_asia_revision_2026-12-12.md) · [전수 대조표](data/east_asia_full_audit.tsv) · [실제 변경 내역](data/east_asia_revision.tsv) · [예외 및 보류](data/east_asia_exceptions.tsv).

한국어와 동일한 공유 키 3개는 원본을 유지한다. 역사 인물 주석과 공용 인명 키가 충돌하는 24건은 보류했다. 한자 원문이 없는 이름의 창작안은 예외표에 표시했으며 사료 고증을 완료한 것으로 간주하지 않는다. 기존 세이브에서의 표시, 새 언어별 키 우선순위, 누락 성씨 키의 다른 바닐라 로컬라이제이션 충돌 검사는 아직 미검증이다. 설치 절차 및 모드 ID는 기존과 같다.

## 2026-12-12 고려식 인명 3차 — 아이누·만주·아무르 원주민

아이누·니브흐·에벤키·나나이·우데게·라무트의 게임 원본 인명 목록 338개 언어별 항목(중복 제거 후 227개 키)을 대조하고 한자 후보를 작성했다. 문헌/사전 기록형 4개, 후대/2차 표기 참고형 4개, 창작 음차 219개. 신규 216개, 기존 코샤마인 표기 1개 교정, 기존 출력과 같은 10개는 감사표에만 기록했다.

| 게임용 인명 파일 | 현재 키 수 |
| --- | ---: |
| goryeo_character_names_l_korean.yml | 941 |
| goryeo_character_names_dynamic_l_korean.yml | 1483 |
| goryeo_dynasty_names_l_korean.yml | 196 |
| 합계 | 2620 |

기존 지명 661개를 포함한 전체 로컬라이제이션 키는 3,281개. 한국어 언어 풀과 공유되는 대상 키는 발견되지 않았지만 대상 외 언어 공유 키 29개 중 28개가 실제 변경된다. 다우르의 공용 몽골어 전체 인명 풀은 별도 범위로 남겼다. 게임 실행 및 기존 세이브는 미검증이다.

[3차 보고서](docs/northern_names_2026-12-12.md) · [전수 대조표](data/northern_names_audit.tsv) · [변경 내역](data/northern_names_revision.tsv) · [공유 키](data/northern_names_shared_keys.tsv).

## 2026-12-12 고려식 인명 4차 — 몽골 및 기존 세이브 누락 인명

몽골어 생성 목록 179개 및 현존 인명의 이름형 가문 1개를 포함한 180개 키를 검토했다. 1542-09-11 세이브에서 선정한 토착 문화 인물 461명의 이름·성씨·가문을 대조해 총 286개 신규 override(몽골 174개, 기타 112개)를 추가했다. 기존 인명 2,620개는 보존한다. 인명 2,906개 + 지명 661개 = 총 3,567개 키. 지명형 가문 100개 키는 보류하고 한국어 공유 키 및 기존 표기를 보호했다. 원본 세이브 및 개별 인물 기록은 커밋하지 않는다. 게임 실행·세이브 적용과 개별 사료 고증은 미검증이다.

[4차 작업 보고서](docs/mongol_names_2026-12-12.md) · [인명 대조표](data/mongol_names_audit.tsv) · [추가 내역](data/mongol_names_revision.tsv) · [공유 키](data/mongol_names_shared_keys.tsv) · [세이브 인명 집계](data/save_native_names_audit.tsv).

## 2026-12-12 고려식 인명 5차 — 하와이·폴리네시아 및 태평양 공용 인명

원본 생성 목록 106개(남성 63, 여성 15, 마오리 가문 28)와 역사 인물/가문 및 변형 38개를 대조했다. 개인명 78개는 게임의 태평양 언어 66개에서 공용한다. 신규 71개, 기존 영어·쿠르드어 공유 override 2개 복원, 순증 69개. 산스크리트어 공유 Turi도 유지한다. 전체 인명 2,975개(일반 1,249, 동적 1,525, 가문 201), 지명 661개 포함 3,636개. 기존 세이브의 대상 언어 인물 128명 중 124명 개인명에 override가 대응하고, 나머지 4명은 동일 표기 또는 보호 키이다. 신규 인물도 같은 키 사용 시 적용될 것으로 예상되나 실제 게임 검증은 남아 있다. 원본 생성 목록 및 세이브는 변경하지 않았다.

[5차 보고서](docs/pacific_names_2026-12-12.md) · [전수 대조표](data/pacific_names_audit.tsv) · [변경 내역](data/pacific_names_revision.tsv) · [세이브 키 집계](data/pacific_names_save_coverage.tsv).

## 2026-12-12 고려식 인명 6차 — 대만·필리핀

대만·필리핀 15개 언어/방언, 41개 문화 정의의 전체 생성 목록(고유 키 248개)을 검토했다. 신규 169개, 기존 36개 유지, 바닐라 동일 35개, 공유 키 보호 5개 및 기존 공유 키 복원 3개. Alon·Datu·Ulan의 전역 override를 제거하고 Anang은 원본 로컬라이제이션 부재로 유지했다. name_pelin.formosan_language만 별도 지정하여 공용 기본 키는 보존한다. 현재 세이브 대상 인물 31명 중 21명 개인명에 override가 대응하고, 2명은 바닐라 동일, 8명은 공유 키 보호/복원 대상이다. 인명 3,141개(일반 1,414, 동적 1,526, 가문 201), 지명 661개 포함 총 3,802개. 지명, 가문 파일, 설치 스크립트와 원본 세이브는 변경하지 않았다. 역사적 기록과 창작 음차를 구분하며 실제 게임 적용은 미검증이다.

[6차 보고서](docs/taiwan_philippines_names_2026-12-12.md) · [전체 생성 목록 감사표](data/taiwan_philippines_names_audit.tsv) · [변경 내역](data/taiwan_philippines_names_revision.tsv) · [공유 키](data/taiwan_philippines_shared_keys.tsv) · [세이브 집계](data/taiwan_philippines_save_coverage.tsv).

## 2026-12-12 고려식 인명 7차 — 마다가스카르·남아프리카

9개 언어/방언 및 문화 정의 50개, 고유 이름 풀 844개를 검토했다. 신규 623개, 기존 override 40개 유지, 바닐라 동일 133개, 추가 변경 없이 보호 48개. 말라가시·스와힐리·반투 공용·쇼나·응구니·소토·코에·크사·투우 이름 풀을 포함한다. 인명 3,764개(일반 2037, 동적 1526, 가문 201), 지명 661개 포함 전체 4,425개. 신규는 규칙 기반 창작 한자 음차이며 개별 역사적 고증과 실제 게임 적용은 미검증이다. 기존 파일의 키와 출력은 보존했다.

[7차 보고서](docs/southern_africa_names_2026-12-12.md) · [전체 감사표](data/southern_africa_names_audit.tsv) · [추가 내역](data/southern_africa_names_revision.tsv) · [공유 키](data/southern_africa_shared_keys.tsv) · [세이브 대조표](data/southern_africa_save_coverage.tsv).

## 2026-12-12 고려식 인명 8차 — 인도네시아·인도양

34개 언어/방언 및 문화 정의 91개. 원본 생성 풀 1337개 + 풀 밖 역사 인물 개인명 48개 = 1385개 검토. 신규 1156개, 기존 override 21개 보존 및 2개 교정, 동일 128개, 보호 77개, 직접 키 부재 1개. 인명 4,920개(일반 3192, 동적 1526, 가문 202), 지명 661개 포함 전체 5,581개. 원사 기록형 세 인명과 불교 관용 음차를 제외한 신규 변환은 창작 음차 중심이다. 공용 몬·아슬리·참·싱할라 이름 풀에 따른 강역 외 적용 가능성을 기록했다. 기존 왕명 2개 외의 키와 출력 보존, 실제 게임 검증 미완료.

[8차 보고서](docs/indonesia_indian_ocean_names_2026-12-12.md) · [전체 감사표](data/indonesia_indian_ocean_names_audit.tsv) · [추가 내역](data/indonesia_indian_ocean_names_revision.tsv) · [공유 키](data/indonesia_indian_ocean_shared_keys.tsv) · [세이브 대조](data/indonesia_indian_ocean_save_coverage.tsv).

### 남은 개발 계획 (개정)

- Phase 9: 중국 문화권(중국어족 12개 언어, 북/남 만다린 방언, 원본 생성 풀 353개 고유 키 및 역사 인물·가문 추가) 한자 독음 대조. 비한족 중국 문화권 별도 분류.
- Phase 10: 아메리카·호주·시베리아 및 뉴기니 추가 인명 (실제 점유 지역 우선).
- Phase 11: 전체 통합 및 기존 세이브·미래 인물 생성 검증.

## 2026-12-12 고려식 인명 9차 — 중국어권

중국어족 12개 언어·관화 방언 2개, 문화 정의 64개. 고유 생성 풀 353개(복합 70개), 구성 및 가문·추가 중국어 표기 키 총 336개를 검토. 신규 4757개, 기존 모드 키 0개 교정. 한자 없는 name_bo와 비대상 공유 기본 키 46개 보호. 일반 3192, 동적 6283, 가문 202, 전체 인명 9677개, 지명 661개 포함 10338개. 제공 역사 인물 파일에서 직접 중국어권 문화 ID 참조 없음; rtr 가문 15개의 name 참조 확인. 복합 이름 어중 독음과 엔진 우선순위, 미제공 이벤트 인물 및 실제 세이브 적용은 미검증. 중국 내 비한족은 Phase 9b로 분류. [9차 보고서](docs/chinese_names_2026-12-12.md) · [이름 풀](data/chinese_names_pool.tsv) · [언어별 감사표](data/chinese_names_audit.tsv) · [변경 내역](data/chinese_names_revision.tsv) · [가문 참조](data/chinese_names_dynasties.tsv) · [비한족 범위](data/chinese_minority_scope.tsv).

## 2026-12-12 고려식 인명 9b차 — 중국 내 비한족 및 공유 인명

18개 언어/방언(다이의 상위 tai_language 포함), 연결 문화 정의 84개(중국 밖 공용 사용자 포함). 고유 생성 풀 1,731개, 언어별 변형과 역사 인물을 포함한 감사 행 1,749개. 신규 1159개, 동일 350개, 공유/외래 이름 보호 214개, 기존 보호 override 26개 유지. 대리 단씨(段), 사캬 관씨(款)를 교정하고 티베트 현대 한자 음차를 일부 참고했다. 나머지는 바닐라 한국어 음역을 바탕으로 한 창작 근사 음차. 공용 타이·튀르크·티베트 등은 중국 밖에서도 바뀔 수 있다. 기존 키 보존. 인명 10836개(일반 4340, 동적 6292, 가문 204), 지명 661개 포함 총 11497개. 실제 게임 및 세이브 검증은 남아 있다. [9b 보고서](docs/chinese_minority_names_2026-12-12.md) · [전체 감사표](data/chinese_minority_names_audit.tsv) · [변경 내역](data/chinese_minority_names_revision.tsv) · [범위](data/chinese_minority_names_scope.tsv) · [공유 키](data/chinese_minority_names_shared_keys.tsv) · [역사 인물](data/chinese_minority_names_history.tsv) · [세이브 집계](data/chinese_minority_names_save_coverage.tsv).

## 2026-12-12 고려식 인명 10차 — 아메리카·호주·시베리아·뉴기니

203개 언어/방언 및 연결 문화 934개(실제 점령 문화 수가 아님), 고유 생성 풀 4,066개와 역사 인물의 풀 밖 개인명 35개 포함 총 4,101개 검토. 신규 3178개(그중 제공 원본 인명 번역에 없던 키 439개), 기존 override 보존. 처리 상태 {"add":3178,"same":428,"protect":337,"existing_protected":140,"existing":11,"missing":7}. 인명 14014개(일반 7505, 동적 6292, 가문 217), 지명 661개 포함 14675개. 이전 세이브 분석의 지역 범위 기준으로 선별했으며 지점별 문화 분포 재해독은 하지 않았다. 신규 표기는 창작 근사 음차이고 게임 적용 및 미정의 키 조회는 미검증. [10차 보고서](docs/american_pacific_names_2026-12-12.md) · [전체 감사표](data/american_pacific_names_audit.tsv) · [변경 내역](data/american_pacific_names_revision.tsv) · [문화권 범위](data/american_pacific_names_scope.tsv) · [공유 키](data/american_pacific_names_shared_keys.tsv) · [역사 인물](data/american_pacific_names_history.tsv) · [세이브 집계](data/american_pacific_names_save_coverage.tsv).

## 2026-12-12 Phase 11-A — 정적 통합 감사

제공 원본 인명 56,648개, 언어/방언 640개, 목표 366개 및 역사 인물/가문 참조를 최신 모드와 다시 대조. 신규 41개(가문 전용 생성 풀 35개 포함), 기존 키 3개 수정. 인명 14055개 + 지명 661개 = 14716개. BOM·문법·모드 중복 PASS; 한국어 및 지정 유럽계 생성 풀 직접 영향 추정 0건. 전체 설치판 바닐라 충돌·신규 키 조회·인게임 검증 미완료. [11-A 감사 보고서](docs/phase11_static_audit_2026-12-12.md) · [수정 내역](data/phase11_revision.tsv) · [이름 풀 대조](data/phase11_pool_coverage.tsv) · [예외](data/phase11_pool_exceptions.tsv) · [인게임 시험 명세](data/phase11_runtime_test_cases.tsv).
