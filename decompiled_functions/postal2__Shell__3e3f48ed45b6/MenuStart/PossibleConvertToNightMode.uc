Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuStart.PossibleConvertToNightMode'
function PossibleConvertToNightMode()
{
	local string URL;

	// End:0x21
	if(__NFUN_130__(__NFUN_119__(NoHolidaysCheckbox, none), NoHolidaysCheckbox.GetValue()))
	{
		return;
	}
	// End:0x13A
	if(P2GameInfoSingle(GetPlayerOwner().Level.Game).IsHoliday('NightMode'))
	{
		qmark = __NFUN_126__(URL, "?");
		// End:0x9B
		if(__NFUN_153__(qmark, 0))
		{
			qmarkparams = __NFUN_234__(URL, __NFUN_147__(__NFUN_125__(URL), qmark));
			BaseURL = __NFUN_128__(URL, qmark);			
		}
		else
		{
			BaseURL = URL;
		}
		pound = __NFUN_126__(BaseURL, "#");
		// End:0xEE
		if(__NFUN_153__(pound, 0))
		{
			poundparams = __NFUN_234__(BaseURL, __NFUN_147__(__NFUN_125__(BaseURL), pound));
			BaseURL = __NFUN_128__(BaseURL, pound);
		}
		// End:0x121
		if(GetPlayerOwner().DoesMapExist(__NFUN_112__("ngt-", BaseURL)))
		{
			BaseURL = __NFUN_112__("ngt-", BaseURL);
		}
		URL = __NFUN_112__(__NFUN_112__(BaseURL, poundparams), qmarkparams);
	}
	return;
}
