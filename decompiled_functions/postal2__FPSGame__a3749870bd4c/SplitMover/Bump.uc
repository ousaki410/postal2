Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.SplitMover.Bump'
function Bump()
{
	local @NULL Other;

	P = Pawn(Other);
	// End:0x44
	if(__NFUN_119__(Other, none))
	{
		PickMoverPathAndCheckLock(Other, Other.Location, Vector(Other.Rotation));
	}
	// End:0xAD
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(bUseTriggered, __NFUN_119__(P, none)), __NFUN_129__(P.IsHumanControlled())), P.IsPlayerPawn()))
	{
		Trigger(P, P);
		P.Controller.WaitForMover(self);
	}
	// End:0xCC
	if(__NFUN_130__(__NFUN_155__(int(BumpType), int(2)), __NFUN_114__(P, none)))
	{
		return;
	}
	// End:0xF4
	if(__NFUN_130__(__NFUN_154__(int(BumpType), int(0)), __NFUN_129__(P.IsPlayerPawn())))
	{
		return;
	}
	// End:0x11A
	if(__NFUN_130__(__NFUN_154__(int(BumpType), int(1)), P.bAmbientCreature))
	{
		return;
	}
	TriggerEvent(BumpEvent, self, P);
	// End:0x15B
	if(__NFUN_130__(__NFUN_119__(P, none), P.IsPlayerPawn()))
	{
		TriggerEvent(PlayerBumpEvent, self, P);
	}
	return;
}
