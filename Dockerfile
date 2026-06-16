FROM poynt2005/docker-wine-dotnet:dotnet48-wine1110-devel-amd64

RUN apt update && apt install -y curl cabextract winbind

RUN set -x -e; \
    entrypoint wineboot --init; \
    while true; do \
      if timeout 30m winetricks --unattended --force mfc42; then \
        break; \
      fi \
    done; \
    while pgrep wineserver >/dev/null; do echo "Waiting for wineserver"; sleep 1; done; \
    rm -rf $HOME/.cache/winetricks;


RUN curl -fsSL --output py-installer.exe https://www.python.org/ftp/python/3.13.14/python-3.13.14-amd64.exe && \
    entrypoint; winetricks win10 && \
    wine py-installer.exe /quiet InstallAllUsers=1 PrependPath=1 Include_launcher=1 InstallLauncherAllUsers=1 && \
    rm py-installer.exe && \
    wine "/root/.wine/drive_c/Program Files/Python313/python.exe" -V

RUN curl -fsSL --output get-pip.py https://bootstrap.pypa.io/get-pip.py && \
    wine "/root/.wine/drive_c/Program Files/Python313/python.exe" get-pip.py && \
    rm get-pip.py && \
    wine "/root/.wine/drive_c/Program Files/Python313/python.exe" -m pip

RUN wine "/root/.wine/drive_c/Program Files/Python313/python.exe" -m pip install "nuitka>=2.0" "zstandard>=0.22" "pefile>=2023.2.7"

RUN mkdir /nuitkacache && cd /nuitkacache && \
    entrypoint; \
    echo "print('ok')" > _warmup.py && \
    wine "/root/.wine/drive_c/Program Files/Python313/python.exe" -m nuitka --standalone --experimental=force-dependencies-pefile --assume-yes-for-downloads  --mingw64 --experimental=force-mingw64 _warmup.py && \
    wine _warmup.dist/_warmup.exe && \
    cd .. && rm -rf /nuitkacache