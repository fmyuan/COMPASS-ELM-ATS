##source ~/.zshrc_elmats

cwd=$(pwd)

export E3SM_SRC_ROOT=${HOME}/mygithub/ATS_REPOS/COMPASS-ELM-ATS/E3SM
export DIN_LOC_ROOT=${HOME}/mygithub/ATS_REPOS/COMPASS-ELM-ATS/inputdata

export TESTS_ROOT=${HOME}/project_e3sm/tests

mkdir -p ${TESTS_ROOT}/cases
mkdir -p ${TESTS_ROOT}/baselines

cd ${E3SM_SRC_ROOT}/cime/scripts

if ./create_test e3sm_land_mytests2 \
  --test-root ${TESTS_ROOT}/cases \
  --baseline-root ${TESTS_ROOT}/baselines \
  -i ${DIN_LOC_ROOT} \
  -m mymac --mpilib mpich --compiler gnu --clean -g --save-timing -o \
  -b mymac_mytests_elmats -t mymac_mytests_elmats --wait &
sleep 10
then
  wait
  echo 'successfully DONE!'

else

  echo "ERROR running mytest locally!"
  exit &?

fi

cd ${cwd}

