Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuVideo.UpdateAvailableResolutions'
function UpdateAvailableResolutions()
{
	local bool bSetMax;

	CurrentRes = ResCombo.GetValue();
	ResCombo.Clear();
	// End:0x4A
	if(__NFUN_122__(ColorCombo.GetValue(), ColorSettings[0]))
	{
		BitDepth = 16;		
	}
	else
	{
		BitDepth = 32;
	}
	NextRes = GetPlayerOwner().ConsoleCommand("GETSUPPORTEDRESOLUTION INDEX=0");
	Index = 0;
	J0x8F:

	// End:0x22E [Loop If]
	if(__NFUN_123__(NextRes, ""))
	{
		i = __NFUN_126__(NextRes, "x");
		width = int(__NFUN_128__(NextRes, i));
		NextRes = __NFUN_234__(NextRes, __NFUN_147__(__NFUN_147__(__NFUN_125__(NextRes), i), 1));
		i = __NFUN_126__(NextRes, "x");
		Height = int(__NFUN_128__(NextRes, i));
		NextRes = __NFUN_234__(NextRes, __NFUN_147__(__NFUN_147__(__NFUN_125__(NextRes), i), 1));
		i = __NFUN_126__(NextRes, "x");
		RefRate = int(__NFUN_128__(NextRes, i));
		NextRes = __NFUN_234__(NextRes, __NFUN_147__(__NFUN_147__(__NFUN_125__(NextRes), i), 1));
		depth = int(NextRes);
		// End:0x1E6
		if(__NFUN_130__(__NFUN_153__(width, 1024), __NFUN_153__(Height, 600)))
		{
			// End:0x1E6
			if(__NFUN_154__(depth, BitDepth))
			{
				UseEntry = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(width), "x"), string(Height)), " - "), AspectRatio(width, Height));
				RESOLUTIONS.Insert(0, 1);
				RESOLUTIONS[0] = UseEntry;
			}
		}
		__NFUN_165__(Index);
		NextRes = GetPlayerOwner().ConsoleCommand(__NFUN_112__("GETSUPPORTEDRESOLUTION INDEX=", string(Index)));
		// [Loop Continue]
		goto J0x8F;
	}
	BubbleSortVideoResolutions(RESOLUTIONS);
	i = 0;
	J0x240:

	// End:0x299 [Loop If]
	if(__NFUN_150__(i, RESOLUTIONS.Length))
	{
		// End:0x28F
		if(__NFUN_154__(ResCombo.FindItemIndex(RESOLUTIONS[i], false), -1))
		{
			ResCombo.AddItem(RESOLUTIONS[i]);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x240;
	}
	// End:0x2D8
	if(bSetMax)
	{
		CurrentRes = RESOLUTIONS[__NFUN_147__(RESOLUTIONS.Length, 1)];
		GetPlayerOwner().ConsoleCommand(__NFUN_112__("SetRes ", CurrentRes));
	}
	ResCombo.SetValue(CurrentRes);
	return;
}
