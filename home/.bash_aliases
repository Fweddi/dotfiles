# Stop the AWS CLI piping output into a pager.
export AWS_PAGER=""

# A bare `copilot` opens with a greeting so the handover check in the global instructions runs without waiting for a first message.
copilot() {
    if [ $# -eq 0 ]; then
        command copilot -i "Hello"
    else
        command copilot "$@"
    fi
}
