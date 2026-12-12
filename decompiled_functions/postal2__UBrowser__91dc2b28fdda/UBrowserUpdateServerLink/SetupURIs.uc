Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserUpdateServerLink.SetupURIs'
function SetupURIs()
{
	MaxURI = 3;
	URIs[3] = __NFUN_112__(__NFUN_112__("/UpdateServer/motd", Level.EngineVersion), ".html");
	URIs[2] = "/UpdateServer/motdfallback.html";
	URIs[1] = "/UpdateServer/masterserver.txt";
	URIs[0] = "/UpdateServer/ircserver.txt";
	return;
}
