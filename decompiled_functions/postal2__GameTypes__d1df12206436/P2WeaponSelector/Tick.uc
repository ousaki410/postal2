Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.Tick'
function Tick()
{
	local float Delta;

	super.Tick(Delta);
	// End:0x18
	if(__NFUN_114__(PlayerOwner, none))
	{
		return;
	}
	// End:0x54
	if(__NFUN_114__(PlayerOwner.Pawn, none))
	{
		// End:0x45
		if(__NFUN_151__(WeaponGroups.Length, 0))
		{
			WeaponGroups.Remove(0, WeaponGroups.Length);
		}
		ResetIndexes();
		SetDestinations(true);
		return;
	}
	i = 0;
	J0x5B:

	// End:0xCE [Loop If]
	if(__NFUN_150__(i, ViewportOwner.LocalInteractions.Length))
	{
		// End:0xC4
		if(__NFUN_130__(__NFUN_119__(P2Screen(ViewportOwner.LocalInteractions[i]), none), P2Screen(ViewportOwner.LocalInteractions[i]).IsRunning()))
		{
			ResetIndexes();
			// [Explicit Break]
			goto J0xCE;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x5B;
	}
	J0xCE:

	SetDestinations(false);
	UpdateScrollOffsets(Delta);
	// End:0x163
	if(ValidIndexesSelected())
	{
		__NFUN_184__(SelectorIdleTime, Delta);
		// End:0x163
		if(__NFUN_132__(__NFUN_130__(__NFUN_130__(Class'Postal2Game.P2GameInfo'.default.bWeaponSelectorAutoSwitch, __NFUN_177__(SelectorIdleTime, TimeoutDelayAuto)), __NFUN_181__(TimeoutDelayAuto, float(0))), __NFUN_130__(__NFUN_130__(__NFUN_129__(Class'Postal2Game.P2GameInfo'.default.bWeaponSelectorAutoSwitch), __NFUN_177__(SelectorIdleTime, TimeoutDelayNormal)), __NFUN_181__(TimeoutDelayNormal, float(0)))))
		{
			ResetIndexes();
		}
	}
	return;
}
