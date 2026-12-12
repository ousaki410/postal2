Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.GrenadeProjectile.SetupThrown'
function SetupThrown()
{
	local float ChargeTime;

	// End:0x37
	if(bArmed)
	{
		// End:0x23
		if(__NFUN_176__(ChargeTime, MinChargeTime))
		{
			ChargeTime = MinChargeTime;
		}
		ThrowMod = 0.4000000;
		MakeSmokeTrail();		
	}
	else
	{
		// End:0x51
		if(__NFUN_176__(ChargeTime, MinTossTime))
		{
			ChargeTime = MinTossTime;
		}
		ThrowMod = 1.0000000;
	}
	speed = __NFUN_171__(speed, ChargeTime);
	// End:0x88
	if(__NFUN_177__(speed, MaxSpeed))
	{
		speed = MaxSpeed;
	}
	// End:0xA6
	if(bArmed)
	{
		TossZ = __NFUN_171__(speed, UpRatio);		
	}
	else
	{
		TossZ = 0.0000000;
	}
	Velocity = GetThrownVelocity(Instigator, Rotation, ThrowMod);
	RandSpin(StartSpinMag);
	return;
}
