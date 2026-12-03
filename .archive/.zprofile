# ZPROFILE_LOADED=$((${ZPROFILE_LOADED:-0} + 1))
# export PATH="$HOME/.{cargo,local}/bin:$PATH"
path=("$HOME"/.{cargo,local}/bin $path)
