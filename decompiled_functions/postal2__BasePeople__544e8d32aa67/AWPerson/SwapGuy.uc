Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.SwapGuy'
static function SwapGuy()
{
	local @NULL OrigSave;

	// End:0x87
	if(bDoCham)
	{
		cham = P2GameInfo(OrigSave.Level.Game).GetChameleon();
		// End:0x87
		if(__NFUN_119__(cham, none))
		{
			cham.UseCurrentSkin(newme);
			// End:0x87
			if(__NFUN_114__(newme.default.HeadSkin, none))
			{
				newme.HeadSkin = none;
				newme.SetupHead();
			}
		}
	}
	// End:0xAF
	if(__NFUN_114__(OrigSave.myHead, none))
	{
		OrigSave.SwapDestroyOldHead(newme);
	}
	// End:0xF8
	if(__NFUN_130__(__NFUN_151__(OrigSave.Skins.Length, 0), __NFUN_114__(OrigSave.Skins[0], OrigSave.BurnSkin)))
	{
		newme.SwapToBurnVictim();
	}
	newme.bReportDeath = OrigSave.bReportDeath;
	i = __NFUN_147__(OrigSave.BoneArr.Length, newme.BoneArr.Length);
	// End:0x16B
	if(__NFUN_151__(i, 0))
	{
		newme.BoneArr.Insert(newme.BoneArr.Length, i);
	}
	i = 0;
	J0x172:

	// End:0x1BE [Loop If]
	if(__NFUN_150__(i, newme.BoneArr.Length))
	{
		newme.BoneArr[i] = OrigSave.BoneArr[i];
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x172;
	}
	i = __NFUN_147__(OrigSave.Stumps.Length, newme.Stumps.Length);
	// End:0x212
	if(__NFUN_151__(i, 0))
	{
		newme.Stumps.Insert(newme.Stumps.Length, i);
	}
	i = 0;
	J0x219:

	// End:0x27B [Loop If]
	if(__NFUN_150__(i, newme.Stumps.Length))
	{
		newme.Stumps[i] = OrigSave.Stumps[i];
		OrigSave.Stumps[i] = none;
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x219;
	}
	newme.bMissingTopHalf = OrigSave.bMissingTopHalf;
	newme.bMissingBottomHalf = OrigSave.bMissingBottomHalf;
	newme.bMissingLegParts = OrigSave.bMissingLegParts;
	newme.bMissingLimbs = OrigSave.bMissingLimbs;
	newme.Tag = OrigSave.Tag;
	newme.Event = OrigSave.Event;
	return;
}
