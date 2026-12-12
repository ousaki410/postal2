Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.LeprechaunGary.TakeDamage'
function TakeDamage()
{
	local int Damage;

	super(AWPerson).TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
	// End:0x53
	if(__NFUN_130__(__NFUN_176__(float(Health), __NFUN_171__(HealthMax, LeprechaunDeathCurlHealthtPct)), __NFUN_119__(LeprechaunController, none)))
	{
		LeprechaunController.NotifyFallDown();
	}
	return;
}
