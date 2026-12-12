Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.ElephantPawn.HurtThings'
function HurtThings()
{
	local @NULL HitPos;

	// End:0xEF
	foreach __NFUN_321__(Class'Engine.Actor', HitActor, Rad, HitPos)
	{
		// End:0xEE
		if(__NFUN_130__(__NFUN_119__(HitActor, self), __NFUN_548__(HitPos, HitActor.Location)))
		{
			CheckP = FPSPawn(HitActor);
			// End:0xB4
			if(__NFUN_130__(__NFUN_119__(CheckP, none), __NFUN_129__(__NFUN_132__(__NFUN_132__(CheckP.bPlayer, CheckP.__NFUN_303__('AuthorityFigure')), CheckP.bPersistent))))
			{
				usedam = float(CheckP.Health);				
			}
			else
			{
				usedam = DamageAmount;
			}
			HitActor.TakeDamage(int(usedam), self, HitActor.Location, HitMomentum, MyDamage);
		}		
	}	
	return;
}
