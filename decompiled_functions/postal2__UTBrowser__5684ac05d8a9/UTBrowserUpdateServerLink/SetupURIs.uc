Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTBrowserUpdateServerLink.SetupURIs'
function SetupURIs()
{
	MaxURI = 3;
	URIs[3] = "/p2mp/p2_motd.html";
	URIs[2] = "/p2mp/p2_motdfallback.html";
	URIs[1] = "/p2mp/p2_masterserver.txt";
	URIs[0] = "/p2mp/p2_ircserver.txt";
	return;
}
