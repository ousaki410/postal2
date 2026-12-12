Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ShootAtAttacker.damageAttitudeTo'
function damageAttitudeTo()
{
	local @NULL Other;

	// End:0x2D
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(Other, none), __NFUN_114__(Other, Pawn)), __NFUN_178__(Damage, float(0))))
	{
		return;
	}
	// End:0x79
	if(__NFUN_132__(SameGang(FPSPawn(Other)), __NFUN_130__(FPSPawn(Other).bPlayer, MyPawn.bPlayerIsFriend)))
	{
		PerformStrategicMoves(true);
		return;		
	}
	else
	{
		// End:0xAC
		if(__NFUN_130__(__NFUN_119__(MyPawn.MyBodyFire, none), __NFUN_114__(MyPawn.LastDamageType, Class'BaseFX.OnFireDamage')))
		{
			return;			
		}
		else
		{
			SetAttacker(FPSPawn(Other));
			GetAngryFromDamage(Damage);
			MakeMoreAlert();
			Say(MyPawn.myDialog.lGotHit);
			// End:0x13D
			if(__NFUN_154__(int(MyPawn.PawnInitialState), int(MyPawn.12)))
			{
				PerformStrategicMoves();
				// End:0x13A
				if(__NFUN_119__(Attacker, Enemy))
				{
					Enemy = Attacker;
					__NFUN_113__('ShootAtAttacker', 'WaitTillFacing');
					return;
				}				
			}
			else
			{
				// End:0x1D1
				if(__NFUN_155__(int(SafePointStatus), 0))
				{
					// End:0x1D1
					if(__NFUN_176__(__NFUN_225__(__NFUN_216__(MyPawn.Location, SafePoint)), 1.0000000))
					{
						SafePointStatus = 0;
						CurrentDist = __NFUN_225__(__NFUN_216__(Attacker.Location, MyPawn.Location));
						// End:0x1B5
						if(__NFUN_176__(CurrentDist, float(256)))
						{
							CurrentDist = 256.0000000;
						}
						StateCount = 10;
						InterestVect = Attacker.Location;
					}
				}
				// End:0x205
				if(__NFUN_130__(__NFUN_155__(int(SafePointStatus), 0), __NFUN_177__(MyPawn.WillUseCover, float(0))))
				{
					RunToSafePoint(float(__NFUN_167__(10)));					
				}
				else
				{
					// End:0x272
					if(__NFUN_176__(float(MyPawn.Health), __NFUN_171__(__NFUN_175__(1.0000000, MyPawn.PainThreshold), MyPawn.HealthMax)))
					{
						InterestPawn = Attacker;
						MakeMoreAlert();
						DangerPos = InterestPawn.Location;
						GotoStateSave('FleeFromAttacker');						
					}
					else
					{
						// End:0x292
						if(__NFUN_178__(__NFUN_195__(), MyPawn.WillDodge))
						{
							StrategicSideStep(StateChange);
						}
						// End:0x2AD
						if(__NFUN_154__(int(StateChange), 0))
						{
							GotoStateSave('AttackedWhileAttacking');							
						}
						else
						{
							return;
						}
					}
				}
			}
			return;
		}
	}
	return;
}
