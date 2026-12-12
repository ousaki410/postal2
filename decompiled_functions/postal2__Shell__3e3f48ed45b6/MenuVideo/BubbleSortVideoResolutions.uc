Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuVideo.BubbleSortVideoResolutions'
function BubbleSortVideoResolutions()
{
	local array<@NULL> Res;

	i = 0;
	J0x07:

	// End:0x190 [Loop If]
	if(__NFUN_150__(i, Res.Length))
	{
		j = 0;
		J0x1E:

		// End:0x186 [Loop If]
		if(__NFUN_150__(j, Res.Length))
		{
			k = __NFUN_126__(Res[i], " ");
			temp = __NFUN_128__(Res[i], k);
			k = __NFUN_126__(temp, "x");
			Width1 = int(__NFUN_128__(temp, k));
			Height1 = int(__NFUN_234__(temp, __NFUN_147__(__NFUN_147__(__NFUN_125__(temp), k), 1)));
			k = __NFUN_126__(Res[j], " ");
			temp = __NFUN_128__(Res[j], k);
			k = __NFUN_126__(temp, "x");
			Width2 = int(__NFUN_128__(temp, k));
			Height2 = int(__NFUN_234__(temp, __NFUN_147__(__NFUN_147__(__NFUN_125__(temp), k), 1)));
			// End:0x17C
			if(__NFUN_132__(__NFUN_150__(Width1, Width2), __NFUN_130__(__NFUN_154__(Width1, Width2), __NFUN_150__(Height1, Height2))))
			{
				temp = Res[i];
				Res[i] = Res[j];
				Res[j] = temp;
			}
			__NFUN_165__(j);
			// [Loop Continue]
			goto J0x1E;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
