
execute_process(
COMMAND git rev-parse --abbrev-ref HEAD
WORKING_DIRECTORY "/home/surya/srsRAN_Project-release_25_10"
OUTPUT_VARIABLE GIT_BRANCH
OUTPUT_STRIP_TRAILING_WHITESPACE
)

execute_process(
COMMAND git log -1 --format=%h
WORKING_DIRECTORY "/home/surya/srsRAN_Project-release_25_10"
OUTPUT_VARIABLE GIT_COMMIT_HASH
OUTPUT_STRIP_TRAILING_WHITESPACE
)

message(STATUS "Generating build information")
configure_file(
  /home/surya/srsRAN_Project-release_25_10/lib/support/versioning/hashes.h.in
  /home/surya/srsRAN_Project-release_25_10/build/hashes.h
)
