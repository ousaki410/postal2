Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Mover.Bump'
function Bump()
{
	local @NULL Other;

	P = Pawn(Other);
	// End:0x79
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(bUseTriggered, __NFUN_119__(P, none)), __NFUN_129__(P.IsHumanControlled())), P.IsPlayerPawn()))
	{
		Trigger(P, P);
		P.Controller.WaitForMover(self);
	}
	// End:0x98
	if(__NFUN_130__(__NFUN_155__(int(BumpType), int(2)), __NFUN_114__(P, none)))
	{
		return;
	}
	// End:0xC0
	if(__NFUN_130__(__NFUN_154__(int(BumpType), int(0)), __NFUN_129__(P.IsPlayerPawn())))
	{
		return;
	}
	// End:0xE6
	if(__NFUN_130__(__NFUN_154__(int(BumpType), int(1)), P.bAmbientCreature))
	{
		return;
	}
	TriggerEvent(BumpEvent, self, P);
	// End:0x127
	if(__NFUN_130__(__NFUN_119__(P, none), P.IsPlayerPawn()))
	{
		TriggerEvent(PlayerBumpEvent, self, P);
	}
	return;
}
