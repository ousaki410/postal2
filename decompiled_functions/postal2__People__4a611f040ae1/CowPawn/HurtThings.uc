Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.CowPawn.HurtThings'
function HurtThings()
{
	local @NULL HitPos;

	// End:0x70
	foreach __NFUN_321__(Class'Engine.Actor', HitActor, Rad, HitPos)
	{
		// End:0x6F
		if(__NFUN_130__(__NFUN_119__(HitActor, self), __NFUN_548__(HitPos, HitActor.Location)))
		{
			HitActor.TakeDamage(int(DamageAmount), self, HitActor.Location, HitMomentum, Class'BaseFX.SmashDamage');
		}		
	}	
	return;
}
