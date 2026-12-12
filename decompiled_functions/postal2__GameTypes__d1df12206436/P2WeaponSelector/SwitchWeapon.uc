Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.SwitchWeapon'
function SwitchWeapon()
{
	local byte f;

	// End:0x3F
	if(__NFUN_129__(ValidIndexesSelected()))
	{
		xCoopRefreshList();
		ViewportOwner.Actor.ConsoleCommand("MENUEXCLUSIVEMODE 1");
	}
	W = none;
	OldGroupIndex = SelectedGroupIndex;
	OldWListIndex = SelectedWListIndex;
	// End:0x83
	if(bRememberLastWeapon)
	{
		PlayerOwner.FindGroupWeapon(f, LastW, Abort);
	}
	J0x83:

	// End:0x18B [Loop If]
	if(__NFUN_130__(__NFUN_132__(__NFUN_132__(__NFUN_114__(W, none), __NFUN_129__(W.HasAmmo())), __NFUN_129__(ValidHandsWeapon(W.Class))), __NFUN_150__(i, 100)))
	{
		// End:0x13C
		if(__NFUN_155__(WeaponGroups[SelectedGroupIndex].InvGroup, int(f)))
		{
			SelectedGroupIndex = GetWeaponGroupSlot(int(f));
			// End:0x120
			if(__NFUN_119__(LastW, none))
			{
				SelectedWListIndex = FindWeaponInWList(LastW, SelectedGroupIndex);				
			}
			else
			{
				SelectedWListIndex = 0;
			}
			// End:0x139
			if(__NFUN_154__(SelectedGroupIndex, -1))
			{
				// [Explicit Break]
				goto J0x18B;
			}			
		}
		else
		{
			__NFUN_165__(SelectedWListIndex);
			// End:0x165
			if(__NFUN_153__(SelectedWListIndex, WeaponGroups[SelectedGroupIndex].WList.Length))
			{
				SelectedWListIndex = 0;
			}
		}
		W = WeaponGroups[SelectedGroupIndex].WList[SelectedWListIndex];
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x83;
	}
	J0x18B:

	// End:0x1E0
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(W, none), __NFUN_129__(W.HasAmmo())), __NFUN_129__(ValidHandsWeapon(W.Class))))
	{
		SelectedGroupIndex = OldGroupIndex;
		SelectedWListIndex = OldWListIndex;		
	}
	else
	{
		GetSoundActor().__NFUN_264__(ScrollingThruGroupSound);
	}
	SelectorIdleTime = 0.0000000;
	return;
}
