Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.FindUnrevealedErrand'
function FindUnrevealedErrand()
{
	local int ErrandIndex;

	__NFUN_165__(ErrandIndex);
	J0x07:

	// End:0x182 [Loop If]
	if(__NFUN_150__(ErrandIndex, Day.NumErrands()))
	{
		// End:0x178
		if(Day.IsErrandActive(ErrandIndex))
		{
			i = 0;
			J0x3E:

			// End:0xAC [Loop If]
			if(__NFUN_150__(i, gs.RevealedErrands.Length))
			{
				// End:0xA2
				if(__NFUN_130__(__NFUN_154__(gs.RevealedErrands[i].Day, DayIndex), __NFUN_154__(gs.RevealedErrands[i].Errand, ErrandIndex)))
				{
					// [Explicit Break]
					goto J0xAC;
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x3E;
			}
			J0xAC:

			// End:0xCB
			if(__NFUN_154__(i, gs.RevealedErrands.Length))
			{
				return ErrandIndex;
			}
			i = 0;
			J0xD2:

			// End:0x140 [Loop If]
			if(__NFUN_150__(i, gs.RevealedLocationTex.Length))
			{
				// End:0x136
				if(__NFUN_130__(__NFUN_154__(gs.RevealedLocationTex[i].Day, DayIndex), __NFUN_154__(gs.RevealedLocationTex[i].Errand, ErrandIndex)))
				{
					// [Explicit Break]
					goto J0x140;
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0xD2;
			}
			J0x140:

			// End:0x178
			if(__NFUN_130__(__NFUN_154__(i, gs.RevealedLocationTex.Length), Day.IsLocationTexActive(ErrandIndex)))
			{
				return ErrandIndex;
			}
		}
		__NFUN_165__(ErrandIndex);
		// [Loop Continue]
		goto J0x07;
	}
	return -1;
	return;
}
