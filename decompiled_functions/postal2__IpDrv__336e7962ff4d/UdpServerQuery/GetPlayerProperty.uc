Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:232 Names Offset:64 Exports Count:330 Exports Offset:49990 Imports Count:66 Imports Offset:49402
GUID:1629639943FB92EF46172DAFDB2D761A
Generations Count:1
Performing command: 'obj decompile IpDrv.UdpServerQuery.GetPlayerProperty'
function GetPlayerProperty()
{
	local string Prop;

	// End:0x8B
	foreach __NFUN_304__(Class'Engine.Controller', C)
	{
		// End:0x8A
		if(__NFUN_130__(__NFUN_119__(C.PlayerReplicationInfo, none), __NFUN_129__(C.PlayerReplicationInfo.bBot)))
		{
			__NFUN_165__(i);
			ResultSet = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(ResultSet, "\\"), Prop), "_"), string(i)), "\\"), C.GetPropertyText(Prop));
		}		
	}	
	return ResultSet;
	return;
}
