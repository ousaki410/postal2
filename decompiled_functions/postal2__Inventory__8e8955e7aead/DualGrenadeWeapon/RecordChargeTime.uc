Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.DualGrenadeWeapon.RecordChargeTime'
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
