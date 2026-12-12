Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuAchievementList.ScrollBy'
function ScrollBy()
{
	local int Value;

	// End:0x3E
	if(__NFUN_130__(__NFUN_152__(ScrollWindowPos, __NFUN_146__(__NFUN_144__(__NFUN_144__(-1, __NFUN_147__(ICON_GRID_Y, IconRowsDisplayed)), __NFUN_146__(128, IconSpacingY)), IconRowsLeftover)), __NFUN_150__(Value, 0)))
	{
		return;
	}
	// End:0x58
	if(__NFUN_130__(__NFUN_153__(ScrollWindowPos, 0), __NFUN_151__(Value, 0)))
	{
		return;
	}
	i = 0;
	J0x5F:

	// End:0x95 [Loop If]
	if(__NFUN_150__(i, ACH_MAX))
	{
		__NFUN_184__(AchIcon[i].WinTop, float(Value));
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x5F;
	}
	__NFUN_161__(ScrollWindowPos, Value);
	return;
}
