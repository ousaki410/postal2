Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.Window.Bump'
function Bump()
{
	local @NULL Other;

	pawnbumper = FPSPawn(Other);
	// End:0x13C
	if(__NFUN_119__(pawnbumper, none))
	{
		usedot = __NFUN_186__(__NFUN_219__(Vector(Rotation), __NFUN_226__(pawnbumper.Velocity)));
		// End:0x139
		if(__NFUN_132__(__NFUN_177__(__NFUN_171__(usedot, __NFUN_225__(pawnbumper.Velocity)), __NFUN_171__(pawnbumper.GroundSpeed, BreakPct)), __NFUN_152__(pawnbumper.Health, 0)))
		{
			Damage = __NFUN_146__(int(__NFUN_172__(__NFUN_225__(pawnbumper.Velocity), float(12))), 1);
			TakeDamage(Damage, pawnbumper, Location, pawnbumper.Velocity, Class'BaseFX.KickingDamage');
			// End:0x139
			if(__NFUN_130__(__NFUN_281__('Broken'), __NFUN_151__(pawnbumper.Health, 0)))
			{
				pawnbumper.StopAcc();
				pawnbumper.TakeDamage(10, none, pawnbumper.Location, __NFUN_211__(__NFUN_214__(pawnbumper.Velocity, float(4))), Class'BaseFX.WindowJumpThroughDamage');
				return;
			}
		}		
	}
	else
	{
		pickbumper = Pickup(Other);
		// End:0x273
		if(__NFUN_119__(pickbumper, none))
		{
			usedot = __NFUN_186__(__NFUN_219__(Vector(Rotation), __NFUN_226__(pickbumper.Velocity)));
			p2pickbumper = P2PowerupPickup(Other);
			// End:0x231
			if(__NFUN_132__(__NFUN_130__(__NFUN_119__(p2pickbumper, none), p2pickbumper.bBreaksWindows), __NFUN_114__(p2pickbumper, none)))
			{
				// End:0x231
				if(__NFUN_177__(__NFUN_171__(usedot, __NFUN_225__(pickbumper.Velocity)), __NFUN_171__(Class'Postal2Game.P2MoCapPawn'.default.GroundSpeed, BreakPct)))
				{
					Damage = int(__NFUN_172__(__NFUN_225__(pickbumper.Velocity), float(10)));
					TakeDamage(Damage, none, Location, __NFUN_211__(__NFUN_214__(pickbumper.Velocity, float(4))), Class'BaseFX.KickingDamage');
					return;
				}
			}
			pickbumper.Velocity = __NFUN_216__(__NFUN_214__(__NFUN_212__(__NFUN_252__(), __NFUN_225__(pickbumper.Velocity)), float(4)), __NFUN_214__(pickbumper.Velocity, float(2)));			
		}
		else
		{
			projbumper = Projectile(Other);
			// End:0x2E0
			if(__NFUN_119__(projbumper, none))
			{
				Damage = __NFUN_146__(int(__NFUN_172__(__NFUN_225__(projbumper.Velocity), float(10))), 1);
				TakeDamage(Damage, none, Location, __NFUN_211__(__NFUN_214__(projbumper.Velocity, float(4))), Class'BaseFX.KickingDamage');
				return;				
			}
			else
			{
				kbumper = KActor(Other);
				// End:0x34D
				if(__NFUN_119__(kbumper, none))
				{
					Damage = __NFUN_146__(int(__NFUN_172__(__NFUN_225__(kbumper.Velocity), float(10))), 1);
					TakeDamage(Damage, none, Location, __NFUN_211__(__NFUN_214__(kbumper.Velocity, float(4))), Class'BaseFX.KickingDamage');
					return;					
				}
				else
				{
					// End:0x3B0
					if(Other.__NFUN_303__('PeoplePart'))
					{
						Damage = __NFUN_146__(int(__NFUN_172__(__NFUN_225__(Other.Velocity), float(10))), 1);
						TakeDamage(Damage, none, Location, __NFUN_211__(__NFUN_214__(Other.Velocity, float(4))), Class'BaseFX.KickingDamage');
						return;
					}
				}
			}
		}
	}
	return;
}
