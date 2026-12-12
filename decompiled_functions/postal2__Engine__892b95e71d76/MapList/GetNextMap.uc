Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.MapList.GetNextMap'
function GetNextMap()
{
	local string ReturnValue;

	CurrentMap = __NFUN_547__();
	// End:0x8A
	if(__NFUN_123__(CurrentMap, ""))
	{
		// End:0x37
		if(__NFUN_124__(__NFUN_234__(CurrentMap, 4), ".fuk"))
		{
			CurrentMap = CurrentMap;			
		}
		else
		{
			CurrentMap = __NFUN_112__(CurrentMap, ".fuk");
		}
		i = 0;
		J0x51:

		// End:0x8A [Loop If]
		if(__NFUN_150__(i, 32))
		{
			// End:0x80
			if(__NFUN_124__(CurrentMap, Maps[i]))
			{
				MapNum = i;
				// [Explicit Break]
				goto J0x8A;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x51;
		}
	}
	J0x8A:

	__NFUN_165__(MapNum);
	// End:0xA7
	if(__NFUN_151__(MapNum, __NFUN_147__(32, 1)))
	{
		MapNum = 0;
	}
	// End:0xC0
	if(__NFUN_122__(Maps[MapNum], ""))
	{
		MapNum = 0;
	}
	__NFUN_536__();
	return Maps[MapNum];
	return;
}
