Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.execMenuRightButton'
function execMenuRightButton()
{
	local @NULL W;

	// End:0xA6
	if(ValidIndexesSelected())
	{
		W = none;
		J0x10:

		// End:0x94 [Loop If]
		if(__NFUN_130__(__NFUN_132__(__NFUN_132__(__NFUN_114__(W, none), __NFUN_129__(W.HasAmmo())), __NFUN_129__(ValidHandsWeapon(W.Class))), __NFUN_150__(i, 100)))
		{
			__NFUN_165__(SelectedGroupIndex);
			SelectedWListIndex = 0;
			CorrectIndexes();
			W = WeaponGroups[SelectedGroupIndex].WList[SelectedWListIndex];
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x10;
		}
		GetSoundActor().__NFUN_264__(ScrollingThruGroupSound);
	}
	return;
}
