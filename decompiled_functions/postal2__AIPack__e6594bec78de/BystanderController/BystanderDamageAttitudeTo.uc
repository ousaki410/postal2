Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.BystanderDamageAttitudeTo'
function BystanderDamageAttitudeTo()
{
	local @NULL Other;

	MyPawn.DropBoltons(MyPawn.Velocity);
	// End:0x316
	if(__NFUN_130__(__NFUN_177__(Damage, float(0)), __NFUN_119__(Other, Pawn)))
	{
		// End:0x2E3
		if(__NFUN_119__(Other, none))
		{
			// End:0x2E0
			if(__NFUN_129__(SameGang(FPSPawn(Other))))
			{
				// End:0xCF
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Pawn(Other), none), P2Pawn(Other).bPlayer), MyPawn.bPlayerIsFriend))
				{
					Say(MyPawn.myDialog.lGotHit);
					// End:0xCC
					if(__NFUN_114__(Attacker, none))
					{
						InterestIsAnnoyingUs(Other, false);
					}					
				}
				else
				{
					SetAttacker(FPSPawn(Other));
					SaveAttackerData();
					GetAngryFromDamage(Damage);
					MakeMoreAlert();
					Say(MyPawn.myDialog.lGotHit);
					// End:0x286
					if(__NFUN_132__(__NFUN_176__(float(MyPawn.Health), __NFUN_171__(__NFUN_175__(1.0000000, MyPawn.PainThreshold), MyPawn.HealthMax)), __NFUN_129__(MyPawn.bHasViolentWeapon)))
					{
						// End:0x1AA
						if(__NFUN_130__(__NFUN_177__(MyPawn.Beg, __NFUN_195__()), __NFUN_129__(__NFUN_258__(MyPawn.LastDamageType, Class'BaseFX.ElectricalDamage'))))
						{
							StartBegging(P2Pawn(Attacker));
							return;							
						}
						else
						{
							DangerPos = Attacker.Location;
							Dir = __NFUN_216__(MyPawn.Location, DangerPos);
							Dir.Z = 0.0000000;
							CurrentDist = __NFUN_225__(Dir);
							GenSafeRangeMin();
							// End:0x244
							if(__NFUN_130__(__NFUN_119__(P2Pawn(Other), none), P2Pawn(Other).bAuthorityFigure))
							{
								InterestPawn = Attacker;
								SetAttacker(none);
								GotoStateSave('FleeFromDanger');
								return;
							}
							InterestPawn = Attacker;
							// End:0x27B
							if(__NFUN_130__(__NFUN_177__(__NFUN_195__(), 0.1000000), __NFUN_129__(DudeDressedAsCop(Attacker))))
							{
								GotoStateSave('FleeFromAttacker');								
							}
							else
							{
								GoFindACop();
							}
							return;
						}						
					}
					else
					{
						// End:0x2BB
						if(__NFUN_132__(__NFUN_254__(MyNextState, 'Thinking'), __NFUN_281__('WalkToTarget')))
						{
							SetNextState('None');
							GotoStateSave('ReactToAttack');							
						}
						else
						{
							// End:0x2D3
							if(__NFUN_255__(MyNextState, 'None'))
							{
								GotoNextState();								
							}
							else
							{
								GotoStateSave('ReactToAttack');
							}
						}
					}
					return;
				}
			}			
		}
		else
		{
			Say(MyPawn.myDialog.lGotHit);
			MyPawn.SetMood(4, 1.0000000);
		}
	}
	return;
}
