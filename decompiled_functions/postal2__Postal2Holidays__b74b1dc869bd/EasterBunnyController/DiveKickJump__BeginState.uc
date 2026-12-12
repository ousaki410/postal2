Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.DiveKickJump.BeginState'
function BeginState()
{
	local float JumpTime;

	LogDebug("Entered DiveKickAirJump state...");
	bAttacking = true;
	Focus = PostalDude;
	// End:0x59
	if(bUseSuperAttacks)
	{
		JumpTime = DiveKickAttacks[1].JumpTime;		
	}
	else
	{
		JumpTime = DiveKickAttacks[0].JumpTime;
	}
	// End:0x94
	if(__NFUN_119__(DiveKickJumpSound, none))
	{
		Pawn.__NFUN_264__(DiveKickJumpSound, 2, 1.0000000, false, 300.0000000);
	}
	AddTimer(JumpTime, 'DiveKickJumpFinished', false);
	AddTimer(__NFUN_171__(JumpTime, DiveKickJumpAnimPct), 'DiveKickJumpInterp', false);
	PlayAnimByDuration(DiveKickJumpAnim, JumpTime, DiveKickBlendTime);
	return;
}
