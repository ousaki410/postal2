Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.PlayerRadarTargetting.HurtTargetPawn'
function HurtTargetPawn()
{
	local @NULL Viewpawn;

	Viewpawn = FPSPawn(ViewTarget);
	// End:0x372
	if(__NFUN_130__(__NFUN_119__(Viewpawn, none), __NFUN_119__(Viewpawn, MyPawn)))
	{
		attackpos = Viewpawn.Location;
		__NFUN_223__(attackpos, __NFUN_212__(__NFUN_252__(), Viewpawn.CollisionRadius));
		Viewpawn.__NFUN_264__(TargetAttackSounds[__NFUN_167__(2)], 1,,,, 0.5000000);
		// End:0xC2
		if(Viewpawn.__NFUN_303__('PLBossPawn'))
		{
			Viewpawn.TakeDamage(int(__NFUN_172__(Viewpawn.HealthMax, float(20))), none, attackpos, __NFUN_252__(), Class'BaseFX.BloodMakingDamage');			
		}
		else
		{
			// End:0x101
			if(__NFUN_154__(int(RadarTargetState), int(7)))
			{
				Viewpawn.TakeDamage(int(Viewpawn.HealthMax), none, attackpos, __NFUN_252__(), Class'BaseFX.BloodMakingDamage');				
			}
			else
			{
				Viewpawn.TakeDamage(int(__NFUN_172__(Viewpawn.HealthMax, float(4))), none, attackpos, __NFUN_252__(), Class'BaseFX.BloodMakingDamage');
			}
		}
		RadarTargetHitMarker.static.NotifyControllersStatic(Level, RadarTargetHitMarker, Viewpawn, Viewpawn, RadarTargetHitMarker.default.CollisionRadius, Viewpawn.Location);
		// End:0x1A9
		if(__NFUN_119__(PersonController(Viewpawn.Controller), none))
		{
			PersonController(Viewpawn.Controller).__NFUN_113__('AttackedByChompy');
		}
		// End:0x284
		if(__NFUN_130__(__NFUN_130__(__NFUN_151__(Viewpawn.Health, 0), __NFUN_154__(int(RadarTargetState), int(7))), __NFUN_129__(Viewpawn.__NFUN_303__('PLBossPawn'))))
		{
			// End:0x241
			if(Viewpawn.__NFUN_303__('AWZombie'))
			{
				Viewpawn.TakeDamage(int(Viewpawn.HealthMax), none, P2MoCapPawn(Viewpawn).myHead.Location, __NFUN_252__(), Class'BaseFX.SledgeDamage');				
			}
			else
			{
				// End:0x284
				if(__NFUN_177__(float(Viewpawn.Health), __NFUN_172__(Viewpawn.HealthMax, float(4))))
				{
					Viewpawn.Died(none, Class'BaseFX.BloodMakingDamage', attackpos);
				}
			}
		}
		// End:0x34D
		if(__NFUN_130__(__NFUN_151__(Viewpawn.Health, 0), __NFUN_150__(int(RadarTargetState), int(7))))
		{
			RadarTargetX = __NFUN_175__(__NFUN_174__(0.5000000, __NFUN_171__(__NFUN_195__(), 0.1000000)), __NFUN_172__(0.1000000, float(2)));
			RadarTargetY = __NFUN_175__(__NFUN_174__(0.5000000, __NFUN_171__(__NFUN_195__(), 0.3000000)), __NFUN_172__(0.3000000, float(2)));
			// End:0x30B
			if(__NFUN_154__(int(RadarTargetState), int(4)))
			{
				RadarTargetState = 5;				
			}
			else
			{
				// End:0x326
				if(__NFUN_154__(int(RadarTargetState), int(5)))
				{
					RadarTargetState = 6;					
				}
				else
				{
					// End:0x33E
					if(__NFUN_154__(int(RadarTargetState), int(6)))
					{
						RadarTargetState = 7;
					}
				}
			}
			__NFUN_113__('PlayerRadarTargetting', 'WatchPawnDie');			
		}
		else
		{
			__NFUN_165__(RadarTargetKills);
			RadarTargetState = 8;
			P2Pawn(Viewpawn).bNoRadarTarget = true;
		}
	}
	return;
}
