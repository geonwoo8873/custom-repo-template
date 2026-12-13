#!/usr/bin/env bash

#### GitHub Actions에서 필요한 환경 변수
init_github_api_context() {
    # GitHub Token: 사용자가 직접 생성하는 것이 아닌, GitHub Actions에서 자동으로 제공된다.
    # Secret을 통해 GitHub Token을 제공받기 때문에, 직접적인 환경 변수를 정의해서는 안되며 노출이 되지 않도록 주의해야 한다.
    GITHUB_TOKEN="${GITHUB_TOKEN:-}"
    if [[ -z "$GITHUB_TOKEN" ]]; then
        fail """
        GITHUB_TOKEN is not set.
        GITHUB_TOKEN이 설정되어 있지 않습니다.
        Result: GITHUB_TOKEN is secret for not recording in logs. be careful not to expose it.
        """
    fi

    GITHUB_EVENT_PATH="${GITHUB_EVENT_PATH:-}"
    if [[ ! -f "$GITHUB_EVENT_PATH" ]]; then
        fail """
        The GITHUB_EVENT_PATH path does not exist.
        GITHUB_EVENT_PATH 경로가 존재하지 않습니다.
        Result: $GITHUB_EVENT_PATH
        """
    fi

    GITHUB_REPOSITORY="${GITHUB_REPOSITORY:-}"
    if [[ -z "$GITHUB_REPOSITORY" ]]; then
        fail """
        GITHUB_REPOSITORY could not be identified.
        GITHUB_REPOSITORY이 확인되지 않았습니다.
        Result: $GITHUB_REPOSITORY
        """
    fi

    # GitHub API URL: 기본적으로 https://api.github.com을 사용한다. 하지만 필요에 따라 변경을 할 수 있지만,
    # 혹여 환경 변수 값을 읽어오지 못하더라도 기본 값을 사용할 수 있도록 해야한다.
    GITHUB_API_URL="${GITHUB_API_URL:-https://api.github.com}"

    export GITHUB_TOKEN GITHUB_EVENT_PATH GITHUB_REPOSITORY GITHUB_API_URL
}

#### PR 관련 환경 변수
init_pr_context() {
    PR_ASSIGNEES="${PR_ASSIGNEES:-$AUTHOR_LOGIN}"

    export PR_ASSIGNEES
}