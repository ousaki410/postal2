Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.SwitchWeapon'
exec function SwitchWeapon()
{
	local byte f;

	// End:0x39
	if(__NFUN_132__(__NFUN_132__(__NFUN_119__(Level.Pauser, none), __NFUN_114__(Pawn, none)), __NFUN_114__(Pawn.Inventory, none)))
	{
		return;
	}
	// End:0x84
	if(__NFUN_130__(__NFUN_119__(Pawn.Weapon, none), __NFUN_119__(Pawn.Weapon.Inventory, none)))
	{
		FindGroupWeapon(f, NWeap, Abort);		
	}
	else
	{
		NWeap = none;
	}
	// End:0xAB
	if(__NFUN_114__(NWeap, none))
	{
		FindGroupWeapon(f, NWeap, Abort);
	}
	// End:0xB8
	if(__NFUN_114__(NWeap, none))
	{
		return;
	}
	// End:0x10F
	if(__NFUN_132__(__NFUN_114__(Pawn.Weapon, none), Pawn.Weapon.bDeleteMe))
	{
		Pawn.PendingWeapon = NWeap;
		Pawn.ChangedWeapon();		
	}
	else
	{
		// End:0x17E
		if(__NFUN_132__(__NFUN_119__(Pawn.Weapon, NWeap), __NFUN_119__(Pawn.PendingWeapon, none)))
		{
			Pawn.PendingWeapon = NWeap;
			// End:0x17E
			if(__NFUN_129__(Pawn.Weapon.PutDown()))
			{
				Pawn.PendingWeapon = none;
			}
		}
	}
	return;
}
