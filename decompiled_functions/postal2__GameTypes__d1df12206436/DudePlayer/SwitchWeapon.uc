Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.SwitchWeapon'
exec function SwitchWeapon()
{
	local byte f;

	// End:0x1D
	if(bBehindView)
	{
		Class'Postal2Game.P2WeaponAttachment'.default.CullDistance = 0.0000000;
	}
	// End:0x75
	if(__NFUN_130__(__NFUN_119__(WeaponSelector, none), Class'Postal2Game.P2GameInfo'.default.bUseWeaponSelector))
	{
		WeaponSelector.SwitchWeapon(f);
		// End:0x72
		if(Class'Postal2Game.P2GameInfo'.default.bWeaponSelectorAutoSwitch)
		{
			WeaponSelector.SwitchWeaponByIndex(true);
		}		
	}
	else
	{
		super(P2Player).SwitchWeapon(f);
	}
	// End:0x9A
	if(__NFUN_119__(Pawn.PendingWeapon, none))
	{
		RegisterLastWeapon();
	}
	return;
}
