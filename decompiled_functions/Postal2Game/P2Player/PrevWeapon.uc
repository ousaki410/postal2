Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.PrevWeapon'
exec function PrevWeapon()
{
	local @NULL CWeap;

	// End:0x23
	if(__NFUN_132__(__NFUN_119__(Level.Pauser, none), __NFUN_114__(Pawn, none)))
	{
		return;
	}
	// End:0x3F
	if(__NFUN_114__(Pawn.Weapon, none))
	{
		SwitchToBestWeapon();
		return;
	}
	// End:0x6F
	if(__NFUN_119__(Pawn.PendingWeapon, none))
	{
		CWeap = P2Weapon(Pawn.PendingWeapon);		
	}
	else
	{
		CWeap = P2Weapon(Pawn.Weapon);
	}
	FindPrevWeapon(CWeap, NWeap, Abort);
	// End:0xEA
	if(__NFUN_154__(int(Abort), 0))
	{
		Pawn.PendingWeapon = NWeap;
		// End:0xEA
		if(__NFUN_119__(Pawn.PendingWeapon, none))
		{
			Pawn.Weapon.PutDown();
		}
	}
	// End:0x124
	if(__NFUN_132__(__NFUN_155__(int(bPrevWeapon), 0), __NFUN_155__(int(bNextWeapon), 0)))
	{
		LastWeaponChange = Level.TimeSeconds;
		__NFUN_165__(RapidWeaponChange);		
	}
	else
	{
		RapidWeaponChange = 0;
	}
	return;
}
