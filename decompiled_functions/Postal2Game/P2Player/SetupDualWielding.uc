Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.SetupDualWielding'
function SetupDualWielding()
{
	local float StartTime;

	// End:0x22
	if(P2DualWieldWeapon(Pawn.Weapon).bDisableDualWielding)
	{
		return;
	}
	// End:0xD2
	if(__NFUN_177__(StartTime, float(0)))
	{
		DualWieldUseTime = StartTime;
		// End:0xCF
		if(__NFUN_130__(__NFUN_119__(P2DualWieldWeapon(Pawn.Weapon), none), __NFUN_129__(P2DualWieldWeapon(Pawn.Weapon).bDualWielding)))
		{
			// End:0xB6
			if(__NFUN_114__(P2DualWieldWeapon(Pawn.Weapon).LeftWeapon, none))
			{
				P2DualWieldWeapon(Pawn.Weapon).SetupDualWielding();
			}
			Pawn.Weapon.__NFUN_113__('ToggleDualWielding');
		}		
	}
	else
	{
		DualWieldUseTime = 0.0000000;
		// End:0x13E
		if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bCheatDualWield), __NFUN_119__(P2DualWieldWeapon(Pawn.Weapon), none)), P2DualWieldWeapon(Pawn.Weapon).bDualWielding))
		{
			Pawn.Weapon.__NFUN_113__('ToggleDualWielding');
		}
	}
	return;
}
