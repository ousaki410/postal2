Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.NotifyWallPushoff'
function NotifyWallPushoff()
{
	local float WallPushoffVel;

	Pawn.__NFUN_3970__(2);
	DiveKickDir.Z = 0.0000000;
	// End:0x3C
	if(bUseSuperAttacks)
	{
		WallPushoffVel = DiveKickAttacks[1].WallPushoffVelocity;		
	}
	else
	{
		WallPushoffVel = DiveKickAttacks[0].WallPushoffVelocity;
	}
	Pawn.Velocity = __NFUN_212__(__NFUN_226__(DiveKickDir), __NFUN_169__(WallPushoffVel));
	Pawn.Velocity.Z = WallPushoffVel;
	return;
}
