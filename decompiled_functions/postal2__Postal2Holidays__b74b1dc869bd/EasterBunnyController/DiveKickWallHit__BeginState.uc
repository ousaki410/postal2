Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.DiveKickWallHit.BeginState'
function BeginState()
{
	local float WallPushoffTime;

	LogDebug("Entered DiveKickWallHit state...");
	bDiveKickWallHit = true;
	Pawn.__NFUN_3970__(4);
	StopMoving();
	// End:0x62
	if(bUseSuperAttacks)
	{
		WallPushoffTime = DiveKickAttacks[1].WallPushoffTime;		
	}
	else
	{
		WallPushoffTime = DiveKickAttacks[0].WallPushoffTime;
	}
	// End:0x9D
	if(__NFUN_119__(DiveKickWallHitSound, none))
	{
		Pawn.__NFUN_264__(DiveKickWallHitSound, 2, 1.0000000, false, 300.0000000);
	}
	PlayAnimByDuration(DiveKickWallHitAnim, WallPushoffTime, DiveKickBlendTime);
	return;
}
