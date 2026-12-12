Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.GrappleFallDown.BeginState'
function BeginState()
{
	local float FallDownTime;

	LogDebug("Entered GrappleFallDown state...");
	Focus = none;
	FocalPoint = __NFUN_215__(Pawn.Location, __NFUN_212__(Vector(Pawn.Rotation), float(8192)));
	// End:0x7C
	if(bUseSuperAttacks)
	{
		FallDownTime = GrappleAttacks[1].FallDownTime;		
	}
	else
	{
		FallDownTime = GrappleAttacks[0].FallDownTime;
	}
	InterpolateSpeed(FallDownTime, 0.0000000, 0);
	AddTimer(FallDownTime, 'GrappleFallDownFinished', false);
	PlayAnimByDuration(GrappleFallAnim, FallDownTime, GrappleBlendTime);
	PlayAttackCancelDialog();
	return;
}
