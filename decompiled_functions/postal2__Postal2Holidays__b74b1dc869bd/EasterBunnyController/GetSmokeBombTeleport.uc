Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.GetSmokeBombTeleport'
function GetSmokeBombTeleport()
{
	local @NULL ReturnValue;

	DistanceToDude = 8192.0000000;
	// End:0x92
	foreach __NFUN_304__(Class'Engine.PathNode', temp)
	{
		// End:0x91
		if(__NFUN_129__(IsPawnFacingActor(PostalDude, temp, 90.0000000)))
		{
			TempDist = __NFUN_225__(__NFUN_216__(PostalDude.Location, temp.Location));
			// End:0x91
			if(__NFUN_130__(__NFUN_177__(TempDist, SmokeBombMinDistance), __NFUN_176__(TempDist, DistanceToDude)))
			{
				DistanceToDude = TempDist;
				TeleportNode = temp;
			}
		}		
	}	
	return TeleportNode;
	return;
}
