Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.DLCMainCW.UpdateMoneyWasted'
function UpdateMoneyWasted()
{
	local float Moneys;

	// End:0x1A
	if(__NFUN_132__(__NFUN_114__(MoneyWasted, none), __NFUN_114__(BuyButton, none)))
	{
		return;
	}
	jewgolds = __NFUN_112__("$", string(Moneys));
	Dot = __NFUN_126__(jewgolds, ".");
	// End:0x61
	if(__NFUN_154__(Dot, __NFUN_125__(jewgolds)))
	{
		jewgolds = __NFUN_112__(jewgolds, "00");		
	}
	else
	{
		// End:0x88
		if(__NFUN_154__(Dot, __NFUN_147__(__NFUN_125__(jewgolds), 1)))
		{
			jewgolds = __NFUN_112__(jewgolds, "0");			
		}
		else
		{
			// End:0xA9
			if(__NFUN_154__(Dot, -1))
			{
				jewgolds = __NFUN_112__(jewgolds, ".00");
			}
		}
	}
	MoneyWasted.SetText(__NFUN_168__(MoneyWastedText, jewgolds));
	// End:0xE5
	if(__NFUN_177__(Moneys, float(0)))
	{
		BuyButton.bDisabled = false;		
	}
	else
	{
		BuyButton.bDisabled = true;
	}
	return;
}
