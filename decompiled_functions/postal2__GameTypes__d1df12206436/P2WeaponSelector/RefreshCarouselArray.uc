Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.RefreshCarouselArray'
protected function RefreshCarouselArray()
{
	local float Inc;

	// End:0x19
	if(__NFUN_151__(WeaponGroupAngles.Length, 0))
	{
		WeaponGroupAngles.Remove(0, WeaponGroupAngles.Length);
	}
	// End:0x27
	if(__NFUN_154__(WeaponGroups.Length, 0))
	{
		return;
	}
	WeaponAngle = __NFUN_172__(360.0000000, float(WeaponGroups.Length));
	i = 0;
	J0x43:

	// End:0x8E [Loop If]
	if(__NFUN_150__(i, WeaponGroups.Length))
	{
		WeaponGroupAngles.Length = __NFUN_146__(WeaponGroupAngles.Length, 1);
		WeaponGroupAngles[__NFUN_147__(WeaponGroupAngles.Length, 1)] = Inc;
		__NFUN_184__(Inc, WeaponAngle);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x43;
	}
	// End:0xB9
	if(ValidIndexesSelected())
	{
		DesCarouselAngle = WeaponGroupAngles[SelectedGroupIndex];
		CarouselAngle = WeaponGroupAngles[SelectedGroupIndex];
	}
	return;
}
