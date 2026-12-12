Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:232 Names Offset:64 Exports Count:330 Exports Offset:49990 Imports Count:66 Imports Offset:49402
GUID:1629639943FB92EF46172DAFDB2D761A
Generations Count:1
Performing command: 'obj decompile IpDrv.UdpServerQuery.GetBasic'
function GetBasic()
{
	local string ReturnValue;

	ResultSet = __NFUN_112__("\\gamename\\", GameSpyGameName());
	ResultSet = __NFUN_112__(__NFUN_112__(ResultSet, "\\gamever\\"), Level.EngineVersion);
	// End:0x9E
	if(__NFUN_130__(__NFUN_153__(MinNetVer, int(Level.MinNetVersion)), __NFUN_152__(MinNetVer, int(Level.EngineVersion))))
	{
		ResultSet = __NFUN_112__(__NFUN_112__(ResultSet, "\\minnetver\\"), string(MinNetVer));		
	}
	else
	{
		ResultSet = __NFUN_112__(__NFUN_112__(ResultSet, "\\minnetver\\"), Level.MinNetVersion);
	}
	ResultSet = __NFUN_112__(__NFUN_112__(ResultSet, "\\location\\"), string(Class'IpDrv.UdpServerUplink'.default.ServerRegion));
	return ResultSet;
	return;
}
