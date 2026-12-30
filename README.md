# TEAM IDEA NOTE

2명이 함께 키워드를 기록하고 연결하는 공동 아이디어 보드입니다.

## 기능
- 이메일/비밀번호 로그인 및 계정 생성
- 키워드와 메모 등록, 수정, 삭제
- 키워드 사이 연결선 생성
- 노드 드래그로 위치 변경
- 연결 지도 / 카드 보기 전환
- Supabase Realtime 동기화

## 1. Supabase 연결 (실제 공동 사용에 필수)
1. https://supabase.com 에서 새 프로젝트를 만듭니다.
2. SQL Editor에서 `supabase-setup.sql` 전체 내용을 실행합니다.
3. Project Settings → API에서 Project URL과 anon/publishable key를 확인합니다.
4. `index.html` 안의 `SUPABASE_URL`, `SUPABASE_ANON_KEY` 값을 교체하고 커밋합니다.
5. Authentication → URL Configuration에서 Site URL을 아래 GitHub Pages 주소로 설정합니다.
6. 두 팀원이 각각 계정을 만들고 로그인합니다.

브라우저에는 anon/publishable key만 사용하세요. service_role 키는 절대 넣지 마세요. 두 명만 사용할 경우 두 계정 생성 후 Supabase Authentication 설정에서 신규 가입을 비활성화할 수 있습니다.

## 2. GitHub Pages 배포
Repository Settings → Pages → Build and deployment → Source를 **GitHub Actions**로 선택합니다. 아래 workflow가 main 브랜치에 push될 때 자동 배포합니다.

사이트 주소: https://aksendmlrlf-stack.github.io/team-idea-note/

Supabase 연결값을 입력하기 전에는 로그인/공동 저장이 활성화되지 않습니다. Supabase 프로젝트 설정을 마쳐야 실제 두 사람 간 데이터 공유와 실시간 동기화가 작동합니다.
