Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.CorrectIndexes'
protected function CorrectIndexes()
{
	// End:0x9D
	if(__NFUN_150__(SelectedWListIndex, 0))
	{
		__NFUN_166__(SelectedGroupIndex);
		__NFUN_185__(DesCarouselAngle, WeaponAngle);
		// End:0x38
		if(__NFUN_150__(SelectedGroupIndex, 0))
		{
			SelectedGroupIndex = __NFUN_147__(WeaponGroups.Length, 1);
		}
		SelectedWListIndex = __NFUN_147__(WeaponGroups[SelectedGroupIndex].WList.Length, 1);
		DesCarouselWLOffset = __NFUN_171__(float(SelectedWListIndex), CurGroupCellSize.X);
		CurCarouselWLOffset = DesCarouselWLOffset;
		DesGroupWLPos = __NFUN_171__(float(SelectedWListIndex), CurGroupCellSize.Y);
		CurGroupWLPos = DesGroupWLPos;		
	}
	else
	{
		// End:0x131
		if(__NFUN_153__(SelectedWListIndex, WeaponGroups[SelectedGroupIndex].WList.Length))
		{
			__NFUN_165__(SelectedGroupIndex);
			__NFUN_184__(DesCarouselAngle, WeaponAngle);
			// End:0xE2
			if(__NFUN_153__(SelectedGroupIndex, WeaponGroups.Length))
			{
				SelectedGroupIndex = 0;
			}
			SelectedWListIndex = 0;
			DesCarouselWLOffset = __NFUN_171__(float(SelectedWListIndex), CurGroupCellSize.X);
			CurCarouselWLOffset = DesCarouselWLOffset;
			DesGroupWLPos = __NFUN_171__(float(SelectedWListIndex), CurGroupCellSize.Y);
			CurGroupWLPos = DesGroupWLPos;
		}
	}
	SelectorIdleTime = 0.0000000;
	return;
}
