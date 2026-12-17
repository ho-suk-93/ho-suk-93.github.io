# ho-suk-93.github.io

Personal site of Ho Suk, served by GitHub Pages at <https://ho-suk-93.github.io>.

## 내용 수정

사이트와 CV의 내용은 모두 **`_data/cv.yml` 한 파일**에 있습니다. 경력, 논문, 특허 등을 추가하거나 고칠 때는 이 파일만 수정하면 됩니다.

- 날짜는 항상 따옴표로 감싸 주세요 (`"2025.10"`). 따옴표가 없으면 YAML이 숫자로 읽어 `2025.1`이 됩니다.
- 저자 목록에 본인 이름을 `profile.name`과 똑같이(`Ho Suk`) 쓰면 사이트에서는 형광펜, CV에서는 굵은 글씨로 강조됩니다. 공동 1저자는 `Ho Suk*`처럼 `*`를 붙입니다.
- 항목 순서는 파일에 적힌 순서 그대로 표시됩니다 (최신순으로 적어 주세요).
- 웹페이지는 GitHub에 push하면 자동으로 다시 만들어집니다.

## CV(PDF) 다시 만들기

`_data/cv.yml`이나 `cv/` 폴더를 고쳐 main에 push하면 GitHub Actions(`.github/workflows/cv.yml`)가 `assets/cv/CV.pdf`를 자동으로 다시 만들어 커밋합니다. 진행 상황은 저장소의 Actions 탭에서 볼 수 있고, Actions 탭의 "Build CV" → "Run workflow"로 직접 실행할 수도 있습니다.

내 컴퓨터에서 직접 만들려면 저장소 루트에서:

```sh
sh cv/build.sh
```

- [Typst](https://typst.app) CLI(`brew install typst`, `winget install --id Typst.Typst`) 또는 Python 패키지(`pip install typst`)가 필요합니다.
- 처음 실행할 때 글꼴(Barlow Semi Condensed, IBM Plex Sans, IBM Plex Sans KR)을 `cv/fonts/`에 내려받습니다. 이 폴더는 커밋되지 않습니다.
- 결과물은 `assets/cv/CV.pdf`에 저장되며, 이 파일을 커밋해야 사이트의 CV 링크에 반영됩니다.
- CV 레이아웃은 `cv/cv.typ`에 있습니다. 인증서 발급번호와 연구 키워드는 사이트에만 표시하고 CV에서는 뺐습니다.

## 파일 구조

| 경로 | 역할 |
| --- | --- |
| `_data/cv.yml` | 사이트와 CV가 함께 쓰는 내용 |
| `index.html` | 메인 페이지 템플릿 (Liquid) |
| `_layouts/default.html` | 상단 바, 섹션 메뉴, 푸터 |
| `_includes/trajectory.svg` | 상단 그림 (관측 궤적 + 불확실성이 있는 세 가지 예측 궤적) |
| `_includes/range.html` | 기간 표시 조각 |
| `assets/css/style.css` | 스타일 (Sass 없이 일반 CSS) |
| `cv/cv.typ`, `cv/build.sh` | CV 템플릿과 빌드 스크립트 |
| `.github/workflows/cv.yml` | push할 때 CV.pdf를 자동으로 다시 만드는 워크플로 |
