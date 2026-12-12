Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.CheckIfShouldCrouch'
function CheckIfShouldCrouch()
{
	local @NULL StartPosition;

	// End:0x4B
	if(__NFUN_132__(__NFUN_129__(Pawn.bCanCrouch), __NFUN_130__(__NFUN_129__(Pawn.bIsCrouched), __NFUN_177__(__NFUN_195__(), Probability))))
	{
		Pawn.bWantsToCrouch = false;
		return;
	}
	__NFUN_229__(Rotation, X, Y, Z);
	projStart = Pawn.Weapon.GetFireStart(X, Y, Z);
	projStart = __NFUN_216__(__NFUN_215__(projStart, StartPosition), Pawn.Location);
	projStart.Z = __NFUN_175__(projStart.Z, __NFUN_171__(1.8000000, __NFUN_175__(Pawn.CollisionHeight, Pawn.CrouchHeight)));
	HitActor = __NFUN_277__(HitLocation, HitNormal, TargetPosition, projStart, false);
	// End:0x128
	if(__NFUN_114__(HitActor, none))
	{
		Pawn.bWantsToCrouch = true;
		return;
	}
	projStart.Z = __NFUN_174__(projStart.Z, __NFUN_171__(1.8000000, __NFUN_175__(Pawn.default.CollisionHeight, Pawn.CrouchHeight)));
	HitActor = __NFUN_277__(HitLocation, HitNormal, TargetPosition, projStart, false);
	// End:0x1A0
	if(__NFUN_114__(HitActor, none))
	{
		Pawn.bWantsToCrouch = false;
		return;
	}
	Pawn.bWantsToCrouch = true;
	return;
}
