Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EWeedActor.Tick'
function Tick()
{
	local float DeltaTime;

	__NFUN_184__(HealCurTime, DeltaTime);
	__NFUN_184__(BurnCurTime, DeltaTime);
	J0x18:

	// End:0x3C [Loop If]
	if(__NFUN_179__(HealCurTime, WeedHealInterval))
	{
		HealPawns();
		__NFUN_185__(HealCurTime, WeedHealInterval);
		// [Loop Continue]
		goto J0x18;
	}
	// End:0x52
	if(__NFUN_179__(BurnCurTime, WeedBurnTime))
	{
		__NFUN_118__('Tick');
	}
	return;
}
