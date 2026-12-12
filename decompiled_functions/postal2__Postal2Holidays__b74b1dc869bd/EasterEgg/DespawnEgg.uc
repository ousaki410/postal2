Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterEgg.DespawnEgg'
function DespawnEgg()
{
	local int i;

	SetDrawType(0);
	__NFUN_262__(false, false, false);
	i = 0;
	J0x15:

	// End:0xC5 [Loop If]
	if(__NFUN_150__(i, EasterEggFragments.Length))
	{
		EggFragmentLoc = __NFUN_215__(Location, Class'Postal2Extras.P2EMath'.static.GetOffset(Rotation, EasterEggFragments[i].EggFragmentOffset));
		EggFragment = __NFUN_278__(Class'Postal2Holidays.EasterEggFragment',,, EggFragmentLoc);
		// End:0xBB
		if(__NFUN_119__(EggFragment, none))
		{
			EggFragment.InitializeFragment(EasterEggFragments[i].EggFragmentMesh, Skins[0]);
			EggFragment.PrePivot = EasterEggFragments[i].EggFragmentPrePivot;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x15;
	}
	// End:0xD8
	if(__NFUN_119__(BreakEmitter, none))
	{
		__NFUN_278__(BreakEmitter);
	}
	// End:0xF8
	if(__NFUN_119__(BreakSound, none))
	{
		__NFUN_264__(BreakSound, 0, 1.0000000, false, 300.0000000);
	}
	__NFUN_280__(RespawnTime, false);
	return;
}
