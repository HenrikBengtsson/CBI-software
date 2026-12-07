#!/usr/bin/env bats

setup() {
    load "${BATS_SUPPORT_HOME:?}/load.bash"
    load "${BATS_ASSERT_HOME:?}/load.bash"
    load "${BATS_FILE_HOME:?}/load.bash"
}


@test "validate executable is of expected version" {
    module load "${MODULE_REPO}" "${MODULE_NAME}/${MODULE_VERSION}"
    version=$(nim --version | head -1 | sed -E 's/.* Version ([^ ]+).*/\1/')
    [[ "${VERSION}" == "${version}" ]]
}

@test "nimble --version works" {
    module load "${MODULE_REPO}" "${MODULE_NAME}/${MODULE_VERSION}"
    run nimble --version
    assert_success
}

@test "nimbase.h exists" {
    assert_file_exist "${PREFIX:?}/lib/nimbase.h"
}

@test "compile and run hello world" {
    module load "${MODULE_REPO}" "${MODULE_NAME}/${MODULE_VERSION}"
    cd "${BATS_TEST_TMPDIR:?}"
    echo 'echo "Hello world"' > hello.nim
    run nim c --hints:off --nimcache:"${BATS_TEST_TMPDIR}/nimcache" -r hello.nim
    assert_success
    assert_output --partial "Hello world"
}
