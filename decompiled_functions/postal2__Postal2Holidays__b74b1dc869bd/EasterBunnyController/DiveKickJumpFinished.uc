Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.DiveKickJumpFinished'
function DiveKickJumpFinished()
{
	local float StartTime;

	Focus = PostalDude;
	Pawn.__NFUN_299__(Rotator(__NFUN_216__(PostalDude.Location, Pawn.Location)));
	Pawn.__NFUN_3970__(4);
	StopMoving();
	// End:0x69
	if(bUseSuperAttacks)
	{
		StartTime = DiveKickAttacks[1].StartTime;		
	}
	else
	{
		StartTime = DiveKickAttacks[0].StartTime;
	}
	AddTimer(StartTime, 'DiveKickStartFinished', false);
	PlayAnimByDuration(DiveKickStartAnim, StartTime, DashAttackBlendTime);
	return;
}
