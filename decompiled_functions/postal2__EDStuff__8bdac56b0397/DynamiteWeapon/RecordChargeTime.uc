Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.DynamiteWeapon.RecordChargeTime'
function RecordChargeTime()
{
	local float usetime;

	// End:0x5C
	if(__NFUN_129__(bChargedTimeSaved))
	{
		usetime = Level.TimeSeconds;
		bChargedTimeSaved = true;
		// End:0x43
		if(__NFUN_177__(__NFUN_175__(usetime, ChargeTime), 0.5000000))
		{
			TurnOffHint();
		}
		ChargeTime = __NFUN_171__(ChargeTimeModifier, __NFUN_175__(usetime, ChargeTime));
	}
	return;
}
