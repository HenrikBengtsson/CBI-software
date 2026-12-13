#!/usr/bin/env bats

setup() {
    load "${BATS_SUPPORT_HOME:?}/load.bash"
    load "${BATS_ASSERT_HOME:?}/load.bash"
    load "${BATS_FILE_HOME:?}/load.bash"
}


@test "validate executable is of expected version" {
    module load "${MODULE_REPO}" "${MODULE_NAME}/${MODULE_VERSION}"
    version=$(quint --version)
    assert_equal "${version}" "${VERSION}"
}

@test "validate help" {
    module load "${MODULE_REPO}" "${MODULE_NAME}/${MODULE_VERSION}"
    run quint --help
    assert_output --partial "quint"
    assert_output --partial "typecheck"
    assert_output --partial "verify"
}

@test "typecheck a minimal specification" {
    module load "${MODULE_REPO}" "${MODULE_NAME}/${MODULE_VERSION}"
    cat > "${BATS_TEST_TMPDIR}/counter.qnt" <<EOF
module counter {
  var n: int
  action init = n' = 0
  action step = n' = n + 1
}
EOF
    run quint typecheck "${BATS_TEST_TMPDIR}/counter.qnt"
    assert_success
}
