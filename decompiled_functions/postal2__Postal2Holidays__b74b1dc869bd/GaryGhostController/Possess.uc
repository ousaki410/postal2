Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.GaryGhostController.Possess'
function Possess()
{
	local @NULL aPawn;

	LogDebug(__NFUN_168__(__NFUN_168__(string(self), "Possess"), string(aPawn)));
	super(Controller).Possess(aPawn);
	aPawn.__NFUN_3970__(2);
	__NFUN_113__('Idle');
	LogDebug(__NFUN_168__(string(self), "Going to Idle"));
	return;
}
