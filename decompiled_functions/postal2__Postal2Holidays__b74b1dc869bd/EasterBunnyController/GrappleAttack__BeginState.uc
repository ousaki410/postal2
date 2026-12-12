Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.GrappleAttack.BeginState'
function BeginState()
{
	local float AttackTime;

	LogDebug("Entered GrappleAttack state...");
	Focus = none;
	FocalPoint = __NFUN_215__(Pawn.Location, __NFUN_212__(Vector(Pawn.Rotation), float(8192)));
	// End:0x7A
	if(bUseSuperAttacks)
	{
		AttackTime = GrappleAttacks[1].AttackTime;		
	}
	else
	{
		AttackTime = GrappleAttacks[0].AttackTime;
	}
	GrappleElapsedTime = 0.0000000;
	GrappleFinishTime = __NFUN_171__(AttackTime, GrappleLiftPct);
	GrappleLiftStart = __NFUN_215__(Pawn.Location, Class'Postal2Extras.P2EMath'.static.GetOffset(Pawn.Rotation, GrappleLiftStartOffset));
	GrappleLiftEnd = __NFUN_215__(Pawn.Location, Class'Postal2Extras.P2EMath'.static.GetOffset(Pawn.Rotation, GrappleLiftDestOffset));
	bGrappleInterp = true;
	PostalDude.__NFUN_3970__(4);
	AddTimer(AttackTime, 'GrappleAttackFinished', false);
	PlayAnimByDuration(GrappleAttackAnim, AttackTime, GrappleBlendTime);
	PlayGrappleGrabDialog();
	return;
}
