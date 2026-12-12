Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.InitBySpawner'
function InitBySpawner()
{
	local @NULL initsp;

	super.InitBySpawner(initsp);
	newsp = AWBasePawnSpawner(initsp);
	// End:0x182
	if(__NFUN_119__(newsp, none))
	{
		// End:0x54
		if(__NFUN_181__(newsp.InitTakesSledgeDamage, float(-1)))
		{
			TakesSledgeDamage = newsp.InitTakesSledgeDamage;
		}
		// End:0x82
		if(__NFUN_181__(newsp.InitTakesMacheteDamage, float(-1)))
		{
			TakesMacheteDamage = newsp.InitTakesMacheteDamage;
		}
		// End:0xB0
		if(__NFUN_181__(newsp.InitTakesScytheDamage, float(-1)))
		{
			TakesScytheDamage = newsp.InitTakesScytheDamage;
		}
		// End:0xDE
		if(__NFUN_181__(newsp.InitTakesZombieSmashDamage, float(-1)))
		{
			TakesZombieSmashDamage = newsp.InitTakesZombieSmashDamage;
		}
		// End:0x100
		if(__NFUN_154__(newsp.InitbStartMissingLegs, 1))
		{
			bStartMissingLegs = true;
			StartMissingLegs();
		}
		// End:0x11C
		if(__NFUN_154__(newsp.InitbLookForZombies, 1))
		{
			bLookForZombies = true;
		}
		// End:0x14A
		if(__NFUN_181__(newsp.InitTimeTillDissolve, float(-1)))
		{
			TimeTillDissolve = newsp.InitTimeTillDissolve;
		}
		// End:0x166
		if(__NFUN_154__(newsp.InitbCheapBloodSpouts, 1))
		{
			bCheapBloodSpouts = true;
		}
		// End:0x182
		if(__NFUN_154__(newsp.InitbNoDismemberment, 1))
		{
			bNoDismemberment = true;
		}
	}
	return;
}
