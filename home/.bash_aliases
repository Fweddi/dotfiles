# Stop the AWS CLI piping output into a pager.
export AWS_PAGER=""

# Copilot CLI only copies through xclip when it thinks there is an X display; the xclip stand-in in bin/ ignores the display and sends the text to the Mac.
export DISPLAY=:0

# A bare `copilot` opens with a greeting so the handover check in the global instructions runs without waiting for a first message.
copilot() {
    if [ $# -eq 0 ]; then
        command copilot -i "Hello"
    else
        command copilot "$@"
    fi
}
