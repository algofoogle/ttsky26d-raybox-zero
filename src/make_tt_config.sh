#!/usr/bin/bash

expected_venv="(ttsky26c)"
if [ $VIRTUAL_ENV_PROMPT != $expected_venv ]; then
    echo "Aborting: VIRTUAL_ENV_PROMPT is '$VIRTUAL_ENV_PROMPT'; expected '$expected_venv'"
    echo "You should make sure you do: source ./env-sky.sh"
    echo "If you want to force the harden to run anyway, you can do:"
    echo "  VIRTUAL_ENV_PROMPT='$expected_venv' $0 $*"
    exit 1
fi

if [ -z "$1" ]; then
    echo "Usage: $0 {configfile_without_json_extension}"
    echo "Example: $0 src/myconfig"
    echo "... will create src/user_config.json then rename it to src/myconfig.json"
    exit 1
fi

configbase="${1%.json}"
configfile="${configbase}.json"

echo "Regenerating user config..."
./tt/tt_tool.py --pdk $PDK --create-user-config
# sed -i -re 's/^[{]/{"ROUTING_CORES":20,/' src/user_config.json
mv src/config_merged.json "$configfile"
ls -al "$configfile"
echo "Top 5 lines of '$configfile':"
head -5 "$configfile"
echo "Optionally edit this file, make varied copies of it..."
echo "...then you can try running: $(dirname "$0")/harden-wrapper.sh \"$configbase\""
echo "(with harden-wrapper.sh, each will get its own respective runs/xxx tag directory)"
