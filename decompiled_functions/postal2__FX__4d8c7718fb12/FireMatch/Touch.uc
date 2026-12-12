Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FireMatch.Touch'
function Touch()
{
	local @NULL Other;

	ThePawn = FPSPawn(Other);
	// End:0x13D
	if(__NFUN_130__(__NFUN_119__(Other, Owner), __NFUN_119__(ThePawn, none)))
	{
		Velocity.X = __NFUN_171__(__NFUN_169__(0.1500000), Velocity.X);
		Velocity.Y = __NFUN_171__(__NFUN_169__(0.1500000), Velocity.Y);
		SurfaceHit();
		// End:0xFE
		if(__NFUN_132__(ThePawn.bExtraFlammable, ThePawn.Controller.__NFUN_281__('Farting')))
		{
			// End:0xE2
			if(__NFUN_119__(LambController(ThePawn.Controller), none))
			{
				LambController(ThePawn.Controller).CatchOnFire(FPSPawn(Instigator));				
			}
			else
			{
				ThePawn.SetOnFire(FPSPawn(Instigator));
			}			
		}
		else
		{
			// End:0x13A
			if(__NFUN_119__(LambController(ThePawn.Controller), none))
			{
				LambController(ThePawn.Controller).InterestIsAnnoyingUs(Owner, false);
			}
		}		
	}
	else
	{
		// End:0x16E
		if(__NFUN_119__(PeoplePart(Other), none))
		{
			PeoplePart(Other).HitByMatch(FPSPawn(Owner));			
		}
		else
		{
			// End:0x195
			if(__NFUN_119__(P2Projectile(Other), none))
			{
				P2Projectile(Other).HitByMatch();				
			}
			else
			{
				// End:0x219
				if(__NFUN_119__(Prop(Other), none))
				{
					// End:0x1D7
					if(__NFUN_130__(__NFUN_180__(__NFUN_225__(Velocity), float(0)), __NFUN_129__(bHitSomething)))
					{
						Velocity = __NFUN_213__(float(800), Vector(Rotation));
					}
					Velocity.X = __NFUN_171__(__NFUN_169__(0.1500000), Velocity.X);
					Velocity.Y = __NFUN_171__(__NFUN_169__(0.1500000), Velocity.Y);
					SurfaceHit();
				}
			}
		}
	}
	return;
}
