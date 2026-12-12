Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.SwitchAfterOutOfAmmo'
function SwitchAfterOutOfAmmo()
{
	local bool ReturnValue;

	// End:0x16
	if(__NFUN_114__(Pawn.Inventory, none))
	{
		return false;
	}
	StopFiring();
	Inv = Pawn.Inventory;
	// End:0x6B
	if(__NFUN_119__(P2Weapon(Pawn.Weapon), none))
	{
		currat = P2Weapon(Pawn.Weapon).CombatRating;
	}
	newrat = -1.0000000;
	J0x76:

	// End:0x136 [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0xED
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Weapon(Inv), none), P2Weapon(Inv).HasAmmo()), __NFUN_177__(P2Weapon(Inv).CombatRating, newrat)))
		{
			newrat = P2Weapon(Inv).CombatRating;
			pickinv = Inv;
		}
		// End:0x11F
		if(__NFUN_154__(int(Level.NetMode), int(NM_Client)))
		{
			__NFUN_165__(Count);
			// End:0x11F
			if(__NFUN_151__(Count, 5000))
			{
				// [Explicit Break]
				goto J0x136;
			}
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x76;
	}
	J0x136:

	// End:0x15D
	if(__NFUN_119__(pickinv, none))
	{
		Pawn.PendingWeapon = Weapon(pickinv);		
	}
	else
	{
		ToggleToHands();
		return false;
	}
	// End:0x196
	if(__NFUN_114__(Pawn.PendingWeapon, Pawn.Weapon))
	{
		Pawn.PendingWeapon = none;
	}
	// End:0x1AC
	if(__NFUN_114__(Pawn.PendingWeapon, none))
	{
		return true;
	}
	// End:0x1EC
	if(__NFUN_132__(__NFUN_114__(Pawn.Weapon, none), Pawn.Weapon.bDeleteMe))
	{
		Pawn.ChangedWeapon();
	}
	// End:0x23B
	if(__NFUN_130__(__NFUN_119__(Pawn.Weapon, Pawn.PendingWeapon), __NFUN_119__(Pawn.PendingWeapon, none)))
	{
		Pawn.Weapon.PutDown();
	}
	return true;
	return;
}
