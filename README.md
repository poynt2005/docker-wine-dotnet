# docker-wine-dotnet: docker-wine with DotNET 64-bit w/Python 13 "Nuitka" Support

以  [dotnet48-wine1110-devel-amd64](https://github.com/poynt2005/docker-wine-dotnet/tree/dotnet48-wine1110-devel-amd64) (64bit Wine) 為 base，  
1. Linux Host 新增 cabextract winbind  
2. winetricks 新增 mfc42  
3. wine 安裝 python 13, pip, nuitka 環境, 並透過 nuitka 安裝 mingw 環境  
4. 更換為 Windows 10  

可以用於 windows 上 64bit python + nuitka 的建置環境  