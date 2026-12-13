#!/usr/bin/env bats

setup() {
    load "${BATS_SUPPORT_HOME:?}/load.bash"
    load "${BATS_ASSERT_HOME:?}/load.bash"
    load "${BATS_FILE_HOME:?}/load.bash"
}


@test "validate executable is of expected version" {
    module load "${MODULE_REPO}" "${MODULE_NAME}/${MODULE_VERSION}"
    run ssh -V
    assert_success
    assert_output --partial "OpenSSH_${VERSION},"
}


@test "ssh-keygen can sign and verify a file" {
    module load "${MODULE_REPO}" "${MODULE_NAME}/${MODULE_VERSION}"
    cd "${BATS_TEST_TMPDIR:?}"
    ssh-keygen -q -t ed25519 -N "" -C test -f key
    echo "hello" > file
    ssh-keygen -Y sign -q -f key -n file file
    assert_file_exist file.sig
    echo "test@example.org $(cat key.pub)" > allowed_signers
    run ssh-keygen -Y verify -f allowed_signers -I test@example.org -n file -s file.sig < file
    assert_success
    assert_output --partial "Good \"file\" signature"

    ## Used by Git when verifying SSH signatures
    run ssh-keygen -Y find-principals -f allowed_signers -s file.sig
    assert_success
    assert_output "test@example.org"
}


@test "uses the system's known hosts" {
    module load "${MODULE_REPO}" "${MODULE_NAME}/${MODULE_VERSION}"
    ## -F: independent of the user's ~/.ssh/config
    run ssh -F "${PREFIX:?}/etc/ssh_config" -G localhost
    assert_success
    assert_output --partial "globalknownhostsfile /etc/ssh/ssh_known_hosts "
}
