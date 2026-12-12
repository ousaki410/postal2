Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.ZHurtThings'
function ZHurtThings()
{
	local @NULL HitPos;

	// End:0xD4
	foreach __NFUN_321__(Class'Engine.Actor', HitActor, Rad, HitPos)
	{
		// End:0xD3
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(HitActor, self), __NFUN_132__(__NFUN_114__(LambController(Controller), none), __NFUN_119__(LambController(Controller).Hero, HitActor))), __NFUN_548__(HitPos, HitActor.Location)))
		{
			// End:0xD3
			if(__NFUN_132__(__NFUN_129__(bOnlyTarget), __NFUN_130__(__NFUN_119__(LambController(Controller), none), __NFUN_114__(LambController(Controller).Attacker, HitActor))))
			{
				HitActor.TakeDamage(int(DamageAmount), self, HitPos, HitMomentum, usedamage);
			}
		}		
	}	
	return;
}
