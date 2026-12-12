Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.DualGrenadeWeapon.CalcAIChargeTime'
function CalcAIChargeTime()
{
	local @NULL perc;

	perc = PersonController(Instigator.Controller);
	// End:0xC7
	if(__NFUN_130__(__NFUN_119__(perc, none), __NFUN_119__(perc.Target, none)))
	{
		Dir = __NFUN_216__(perc.Target.Location, Instigator.Location);
		ChargeTime = __NFUN_172__(__NFUN_225__(Dir), __NFUN_174__(ChargeDistRatio, __NFUN_175__(__NFUN_171__(__NFUN_195__(), aimerror), __NFUN_172__(aimerror, float(2)))));
		// End:0xAD
		if(__NFUN_177__(ChargeTime, ChargeTimeMaxAI))
		{
			ChargeTime = ChargeTimeMaxAI;
		}
		// End:0xC7
		if(__NFUN_176__(ChargeTime, ChargeTimeMinAI))
		{
			ChargeTime = ChargeTimeMinAI;
		}
	}
	return;
}
