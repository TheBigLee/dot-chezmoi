export OP_PLUGIN_ALIASES_SOURCED=1
claude() {
    op plugin run -- claude "$@"
}
gh() {
    op plugin run -- gh "$@"
}
