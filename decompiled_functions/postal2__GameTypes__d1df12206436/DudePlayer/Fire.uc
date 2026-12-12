Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.Fire'
exec function Fire()
{
	local float Value;

	// End:0x77
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(WeaponSelector, none), WeaponSelector.ValidIndexesSelected()), Class'Postal2Game.P2GameInfo'.default.bUseWeaponSelector))
	{
		// End:0x77
		if(__NFUN_130__(WeaponSelector.SwitchWeaponByIndex(), __NFUN_129__(Class'Postal2Game.P2GameInfo'.default.bWeaponSelectorAutoSwitch)))
		{
			// End:0x75
			if(__NFUN_119__(Pawn.PendingWeapon, none))
			{
				RegisterLastWeapon();
			}
			return;
		}
	}
	super(P2Player).Fire(Value);
	return;
}
