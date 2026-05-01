# PRIVACY_BLOCKLIST.md
#
# Blocklist source for verify_self.sh. Each line is a literal string
# that must not appear anywhere in the public-facing repo files.
# Lines beginning with # are comments and are ignored. Empty lines
# are ignored.
#
# Maintain this list before any push. The verify_self.sh gate refuses
# to green-light commits that contain blocklisted strings.

# API key shapes
sk-or-v1-
sk-ant-

# Personal-path leaks (Windows user dirs)
C:\Users\Austin
C:/Users/Austin

# Internal codenames not approved for public release
# Note: 0sXai, ce-rd-os are public sister-project identifiers; not blocked.
FxD
FATEx
FATExDAO
SageX
sageXai
OpenBrainLM
OBL

# Personal email addresses
@gmail.com

# Slack workspace identifiers (placeholder, fill in when known)
# .slack.com
