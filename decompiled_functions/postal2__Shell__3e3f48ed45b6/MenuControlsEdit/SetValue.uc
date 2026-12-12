Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEdit.SetValue'
function SetValue()
{
	local @NULL bind;

	iIter = 0;
	J0x07:

	// End:0x21F [Loop If]
	if(__NFUN_150__(iIter, bind.astrKeys.Length))
	{
		// End:0x215
		if(__NFUN_151__(__NFUN_125__(bind.astrKeys[iIter]), 0))
		{
			strAliases = aBaselines[bind.aiKeys[iIter]];
			// End:0x97
			if(bind.ctrl.bNoClear)
			{
				strAliases = GetPlayerOwner().ConsoleCommand(__NFUN_168__("KEYBINDING", bind.astrKeys[iIter]));
			}
			aStrAliases = Split(strAliases, "|");
			bFound = false;
			i = 0;
			J0xBA:

			// End:0xFA [Loop If]
			if(__NFUN_150__(i, aStrAliases.Length))
			{
				// End:0xF0
				if(IsBinding(aStrAliases[i], bind.ctrl))
				{
					bFound = true;
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0xBA;
			}
			// End:0x215
			if(__NFUN_129__(bFound))
			{
				// End:0x124
				if(__NFUN_151__(__NFUN_125__(strAliases), 0))
				{
					strAliases = __NFUN_112__(strAliases, " | ");
				}
				strAliases = __NFUN_112__(strAliases, bind.ctrl.strAlias);
				GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("SET Input", bind.astrKeys[iIter]), strAliases));
				// End:0x215
				if(__NFUN_130__(__NFUN_151__(__NFUN_125__(strAliases), 0), __NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_151__(__NFUN_126__(strAliases, "MenuUpButton"), -1), __NFUN_151__(__NFUN_126__(strAliases, "MenuDownButton"), -1)), __NFUN_151__(__NFUN_126__(strAliases, "MenuLeftButton"), -1)), __NFUN_151__(__NFUN_126__(strAliases, "MenuRightButton"), -1))))
				{
					bMultipleBindWarning = true;
				}
			}
		}
		__NFUN_165__(iIter);
		// [Loop Continue]
		goto J0x07;
	}
	// End:0x23E
	if(bMultipleBindWarning)
	{
		MessageBox(MultiBindWarningTitle, MultiBindWarningText, 2, 3, 3);
	}
	return;
}
