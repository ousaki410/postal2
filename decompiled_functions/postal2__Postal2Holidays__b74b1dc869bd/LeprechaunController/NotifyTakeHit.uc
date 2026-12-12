Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.LeprechaunController.NotifyTakeHit'
function NotifyTakeHit()
{
	local @NULL instigatedBy;

	PlayPainSound();
	// End:0x3A
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_281__('RunToPotOfGold'), __NFUN_281__('JumpIntoPotOfGold')), __NFUN_281__('FallDown')), __NFUN_281__('DeathCurl')))
	{
		return;
	}
	// End:0x6F
	if(__NFUN_130__(__NFUN_119__(instigatedBy.Controller, none), __NFUN_129__(instigatedBy.Controller.bIsPlayer)))
	{
		return;
	}
	PostalDude = instigatedBy;
	GotoRunToPotOfGoldState();
	return;
}
