Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_ChangeWeapon.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x71
	if(__NFUN_130__(__NFUN_132__(__NFUN_114__(newWeapon, none), bSwitchToHands), __NFUN_119__(FPSPawn(C.Pawn), none)))
	{
		SwitchedWeapon = Weapon(C.Pawn.FindInventoryType(FPSPawn(C.Pawn).GetHandsClass()));
	}
	// End:0xA4
	if(__NFUN_114__(SwitchedWeapon, none))
	{
		SwitchedWeapon = Weapon(C.Pawn.FindInventoryType(newWeapon));
	}
	C.__NFUN_231__(__NFUN_168__(__NFUN_168__(string(C.Pawn), "switching to weapon"), string(SwitchedWeapon)));
	// End:0xEC
	if(__NFUN_114__(SwitchedWeapon, none))
	{
		return false;
	}
	C.Pawn.PendingWeapon = SwitchedWeapon;
	C.Pawn.ChangedWeapon();
	// End:0x13A
	if(bWaitUntilReady)
	{
		C.CurrentAction = self;
	}
	return bWaitUntilReady;
	return;
}
