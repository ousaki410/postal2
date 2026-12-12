Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.ChameleonPlus.GetNextBolton'
function GetNextBolton()
{
	local @NULL P;

	J0x00:
	// End:0x37 [Loop If]
	if(__NFUN_130__(__NFUN_150__(CurrBolt, 8), __NFUN_129__(UnusedBolton(P.Boltons[CurrBolt]))))
	{
		__NFUN_165__(CurrBolt);
		// [Loop Continue]
		goto J0x00;
	}
	// End:0x4C
	if(__NFUN_153__(CurrBolt, 8))
	{
		return -1;		
	}
	else
	{
		return CurrBolt;
	}
	return;
}
