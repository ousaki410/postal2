Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:232 Names Offset:64 Exports Count:330 Exports Offset:49990 Imports Count:66 Imports Offset:49402
GUID:1629639943FB92EF46172DAFDB2D761A
Generations Count:1
Performing command: 'obj decompile IpDrv.UdpServerQuery.GetInfo'
function GetInfo()
{
	local string ReturnValue;

	ServerName = Level.Game.GameReplicationInfo.ServerName;
	ReplaceText(ServerName, "\\", "");
	ResultSet = __NFUN_112__("\\hostname\\", ServerName);
	ResultSet = __NFUN_112__(__NFUN_112__(ResultSet, "\\hostport\\"), string(Level.Game.GetServerPort()));
	ResultSet = __NFUN_112__(__NFUN_112__(ResultSet, "\\maptitle\\"), Level.Title);
	MapName = __NFUN_128__(string(Level), __NFUN_126__(string(Level), "."));
	ResultSet = __NFUN_112__(__NFUN_112__(ResultSet, "\\mapname\\"), MapName);
	ResultSet = __NFUN_112__(__NFUN_112__(ResultSet, "\\gametype\\"), GetItemName(Level.Game.GameName));
	ResultSet = __NFUN_112__(__NFUN_112__(ResultSet, "\\numplayers\\"), string(Level.Game.NumPlayers));
	ResultSet = __NFUN_112__(__NFUN_112__(ResultSet, "\\maxplayers\\"), string(Level.Game.MaxPlayers));
	ResultSet = __NFUN_112__(ResultSet, "\\gamemode\\openplaying");
	ResultSet = __NFUN_112__(__NFUN_112__(ResultSet, "\\gamever\\"), Level.EngineVersion);
	// End:0x233
	if(__NFUN_130__(__NFUN_153__(MinNetVer, int(Level.MinNetVersion)), __NFUN_152__(MinNetVer, int(Level.EngineVersion))))
	{
		ResultSet = __NFUN_112__(__NFUN_112__(ResultSet, "\\minnetver\\"), string(MinNetVer));		
	}
	else
	{
		ResultSet = __NFUN_112__(__NFUN_112__(ResultSet, "\\minnetver\\"), Level.MinNetVersion);
	}
	ResultSet = __NFUN_112__(ResultSet, Level.Game.GetInfo());
	return ResultSet;
	return;
}
