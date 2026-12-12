Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.DiveKickJumpInterp'
function DiveKickJumpInterp()
{
	local float JumpTime;

	// End:0x30
	if(bUseSuperAttacks)
	{
		JumpTime = DiveKickAttacks[1].JumpTime;
		JumpExponent = DiveKickAttacks[1].JumpExponent;		
	}
	else
	{
		JumpTime = DiveKickAttacks[0].JumpTime;
		JumpExponent = DiveKickAttacks[0].JumpExponent;
	}
	JumpTime = __NFUN_175__(JumpTime, __NFUN_171__(JumpTime, DiveKickJumpAnimPct));
	JumpDest = Pawn.Location;
	__NFUN_184__(JumpDest.Z, GetDiveKickJumpHeight());
	InterpolateByDuration(JumpTime, JumpDest, 0, JumpExponent);
	// End:0xD4
	if(__NFUN_119__(DiveKickLandEmitter, none))
	{
		__NFUN_278__(DiveKickLandEmitter,,, __NFUN_215__(Pawn.Location, DiveKickLandEmitterOffset));
	}
	return;
}
