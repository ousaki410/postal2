Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.NextWeapon'
exec function NextWeapon()
{
	// End:0x1D
	if(bBehindView)
	{
		Class'Postal2Game.P2WeaponAttachment'.default.CullDistance = 0.0000000;
	}
	// End:0x60
	if(__NFUN_130__(__NFUN_119__(P2Weapon(Pawn.Weapon), none), P2Weapon(Pawn.Weapon).IsZoomed()))
	{
		super(P2Player).NextWeapon();
		return;
	}
	// End:0x115
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(WeaponSelector, none), Class'Postal2Game.P2GameInfo'.default.bUseWeaponSelector), __NFUN_129__(Pawn.Weapon.__NFUN_281__('WaitingOnBlade'))))
	{
		WeaponSelector.NextWeapon();
		// End:0xE9
		if(__NFUN_132__(__NFUN_155__(int(bPrevWeapon), 0), __NFUN_155__(int(bNextWeapon), 0)))
		{
			LastWeaponChange = Level.TimeSeconds;
			__NFUN_165__(RapidWeaponChange);			
		}
		else
		{
			RapidWeaponChange = 0;
		}
		// End:0x112
		if(Class'Postal2Game.P2GameInfo'.default.bWeaponSelectorAutoSwitch)
		{
			WeaponSelector.SwitchWeaponByIndex(true);
		}		
	}
	else
	{
		super(P2Player).NextWeapon();
	}
	// End:0x135
	if(__NFUN_119__(Pawn.PendingWeapon, none))
	{
		RegisterLastWeapon();
	}
	return;
}
