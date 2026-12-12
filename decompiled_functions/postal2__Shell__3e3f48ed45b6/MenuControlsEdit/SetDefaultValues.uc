Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEdit.SetDefaultValues'
function SetDefaultValues()
{
	local int iIter;

	iIter = 0;
	J0x07:

	// End:0xEC [Loop If]
	if(__NFUN_150__(iIter, aBindings.Length))
	{
		ClearValue(aBindings[iIter]);
		UnloadValue(aBindings[iIter]);
		iDef = 0;
		J0x40:

		// End:0xAF [Loop If]
		if(__NFUN_150__(iDef, Defaults.Length))
		{
			// End:0xA5
			if(IsBinding(Defaults[iDef].alias, aBindings[iIter].ctrl))
			{
				SetKey(aBindings[iIter], GetKey(Defaults[iDef].Key), -1);
			}
			__NFUN_165__(iDef);
			// [Loop Continue]
			goto J0x40;
		}
		SetValue(aBindings[iIter]);
		SortKeysByDefaults(aBindings[iIter]);
		ShowKeyStrs(aBindings[iIter]);
		__NFUN_165__(iIter);
		// [Loop Continue]
		goto J0x07;
	}
	LookAndFeel.PlayBigSound(self);
	return;
}
