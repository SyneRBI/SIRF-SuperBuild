set -x
if test $UID -eq 0; then
  # sourced from run-hooks.sh: $0=start.sh, $@=hook dir,
  # so re-exec this hook itself (hook_file)
  rc=0
  sudo --preserve-env --set-home --user "$NB_USER" bash "${hook_file:-$0}" || rc=$?
  [ -n "${hook_file:-}" ] && return $rc
  exit $rc
fi
SB_PATH=$(dirname "$(dirname "$SIRF_PATH")")
pushd ~/work
for repo in SIRF-Exercises CIL-Demos; do
  test -d ${repo} || cp -dR "${SB_PATH}/../${repo}" .
done
./SIRF-Exercises/scripts/download_data.sh ${SIRF_DOWNLOAD_DATA_ARGS:-}

echo "link SIRF-Contrib into ~/work"
if test ! -d SIRF-contrib || test ! -L SIRF-contrib ; then
  echo "Creating link to SIRF-contrib"
  ln -s "${SIRF_INSTALL_PATH}/python/sirf/contrib" SIRF-contrib
fi
popd
