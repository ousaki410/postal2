Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MpPawn.GetHeadShotDamageMP'
function GetHeadShotDamageMP()
{
	local Class ThisDamage;

	// End:0x26
	if(__NFUN_114__(ThisDamage, Class'BaseFX.MachineGunDamage'))
	{
		Damage = int(__NFUN_171__(0.1700000, HealthMax));		
	}
	else
	{
		// End:0x4C
		if(__NFUN_114__(ThisDamage, Class'BaseFX.ShotGunDamage'))
		{
			Damage = int(__NFUN_171__(0.2000000, HealthMax));			
		}
		else
		{
			// End:0x6F
			if(__NFUN_119__(ThisDamage, Class'BaseFX.RifleDamage'))
			{
				Damage = int(__NFUN_171__(0.5000000, HealthMax));
			}
		}
	}
	// End:0xA2
	if(__NFUN_177__(FlavinNum, float(0)))
	{
		Damage = int(__NFUN_174__(float(Damage), __NFUN_171__(__NFUN_171__(float(Damage), FlavinNum), FlavinMult)));
	}
	return Damage;
	return;
}
