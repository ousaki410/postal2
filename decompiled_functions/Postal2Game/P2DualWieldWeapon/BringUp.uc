Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2DualWieldWeapon.BringUp'
simulated function BringUp()
{
	// End:0x11
	if(bDisableDualWielding)
	{
		super.BringUp();
		return;
	}
	// End:0xAA
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(RightWeapon, none), __NFUN_119__(P2Player(Pawn(Owner).Controller), none)), __NFUN_132__(__NFUN_177__(P2Player(Pawn(Owner).Controller).DualWieldUseTime, float(0)), P2Player(Pawn(Owner).Controller).bCheatDualWield)))
	{
		// End:0x9F
		if(__NFUN_114__(LeftWeapon, none))
		{
			SetupDualWielding();
		}
		bDualWielding = true;		
	}
	else
	{
		// End:0x11C
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_114__(RightWeapon, none), __NFUN_119__(P2Pawn(Owner), none)), __NFUN_114__(P2Player(Pawn(Owner).Controller), none)), P2Pawn(Owner).bForceDualWield))
		{
			// End:0x111
			if(__NFUN_114__(LeftWeapon, none))
			{
				SetupDualWielding();
			}
			bDualWielding = true;			
		}
		else
		{
			bDualWielding = false;
		}
	}
	// End:0x149
	if(__NFUN_130__(bDualWielding, __NFUN_119__(LeftWeapon, none)))
	{
		LeftWeapon.BringUp();
	}
	SetLeftArmVisibility();
	ChangeWeaponHoldStyle();
	super.BringUp();
	return;
}
