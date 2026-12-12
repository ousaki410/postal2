Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.FinisherFallDown.BeginState'
function BeginState()
{
	LogDebug("Entered FinisherFallDown state...");
	Focus = none;
	FocalPoint = __NFUN_215__(Pawn.Location, __NFUN_212__(Vector(Pawn.Rotation), float(8192)));
	InterpolateSpeed(FinisherAttack.FallDownTime, 0.0000000, 0);
	AddTimer(FinisherAttack.FallDownTime, 'FinisherFallDownFinished', false);
	PlayAnimByDuration(GrappleFallAnim, FinisherAttack.FallDownTime, FinisherBlendTime);
	PlayAttackCancelDialog();
	return;
}
