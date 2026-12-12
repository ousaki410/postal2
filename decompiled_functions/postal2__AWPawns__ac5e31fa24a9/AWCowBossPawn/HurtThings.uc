Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowBossPawn.HurtThings'
function HurtThings()
{
	local @NULL HitPos;

	// End:0x105
	foreach __NFUN_321__(Class'Engine.Actor', HitActor, Rad, HitPos)
	{
		// End:0x104
		if(__NFUN_130__(__NFUN_119__(HitActor, self), __NFUN_548__(HitPos, HitActor.Location)))
		{
			CheckP = FPSPawn(HitActor);
			// End:0xCA
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(CheckP, none), __NFUN_151__(CheckP.Health, 0)), __NFUN_129__(__NFUN_132__(__NFUN_132__(CheckP.bPlayer, CheckP.__NFUN_303__('AuthorityFigure')), CheckP.bPersistent))))
			{
				usedam = float(CheckP.Health);				
			}
			else
			{
				usedam = DamageAmount;
			}
			HitActor.TakeDamage(int(usedam), self, HitActor.Location, HitMomentum, MyChargeDamage);
		}		
	}	
	return;
}
