Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEdit.SortKeysByDefaults'
function SortKeysByDefaults()
{
	local @NULL bind;

	// End:0x17A
	if(__NFUN_151__(Categories.Length, 0))
	{
		iDef = 0;
		J0x13:

		// End:0x17A [Loop If]
		if(__NFUN_150__(iDef, Defaults.Length))
		{
			// End:0x170
			if(__NFUN_122__(Defaults[iDef].alias, bind.ctrl.strAlias))
			{
				iKeyPos = FindStr(bind.astrKeys, Defaults[iDef].Key);
				// End:0x170
				if(__NFUN_153__(iKeyPos, 0))
				{
					iCatPos = FindStr(Categories, Defaults[iDef].Cat);
					// End:0x170
					if(__NFUN_153__(iCatPos, 0))
					{
						iKeyTemp = bind.aiKeys[iKeyPos];
						// End:0xF7
						if(__NFUN_152__(bind.astrKeys.Length, iCatPos))
						{
							bind.astrKeys.Length = __NFUN_146__(iCatPos, 1);
							bind.aiKeys.Length = __NFUN_146__(iCatPos, 1);
						}
						bind.astrKeys[iKeyPos] = bind.astrKeys[iCatPos];
						bind.aiKeys[iKeyPos] = bind.aiKeys[iCatPos];
						bind.astrKeys[iCatPos] = Defaults[iDef].Key;
						bind.aiKeys[iCatPos] = iKeyTemp;
					}
				}
			}
			__NFUN_165__(iDef);
			// [Loop Continue]
			goto J0x13;
		}
	}
	return;
}
