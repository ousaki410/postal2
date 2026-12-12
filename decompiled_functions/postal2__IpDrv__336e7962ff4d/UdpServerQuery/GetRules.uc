Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:232 Names Offset:64 Exports Count:330 Exports Offset:49990 Imports Count:66 Imports Offset:49402
GUID:1629639943FB92EF46172DAFDB2D761A
Generations Count:1
Performing command: 'obj decompile IpDrv.UdpServerQuery.GetRules'
function GetRules()
{
	local string ReturnValue;

	ResultSet = Level.Game.GetRules();
	// End:0x81
	if(__NFUN_123__(Level.Game.GameReplicationInfo.AdminName, ""))
	{
		ResultSet = __NFUN_112__(__NFUN_112__(ResultSet, "\\AdminName\\"), Level.Game.GameReplicationInfo.AdminName);
	}
	// End:0xE5
	if(__NFUN_123__(Level.Game.GameReplicationInfo.AdminEmail, ""))
	{
		ResultSet = __NFUN_112__(__NFUN_112__(ResultSet, "\\AdminEMail\\"), Level.Game.GameReplicationInfo.AdminEmail);
	}
	// End:0x145
	if(__NFUN_130__(__NFUN_119__(Level.Game.AccessControl, none), Level.Game.AccessControl.RequiresPassword()))
	{
		ResultSet = __NFUN_112__(ResultSet, "\\password\\1");		
	}
	else
	{
		ResultSet = __NFUN_112__(ResultSet, "\\password\\0");
	}
	return ResultSet;
	return;
}
