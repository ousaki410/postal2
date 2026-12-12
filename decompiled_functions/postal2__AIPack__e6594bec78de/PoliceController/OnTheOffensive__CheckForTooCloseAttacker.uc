Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.OnTheOffensive.CheckForTooCloseAttacker'
function CheckForTooCloseAttacker()
{
	local byte StateChange;

	// End:0x1D3
	if(__NFUN_129__(Attacker.ViolentWeaponNotEquipped()))
	{
		// End:0x1D3
		if(TooCloseWithWeapon(Attacker))
		{
			// End:0x1C3
			if(__NFUN_129__(bHateAttacker))
			{
				p2weap = P2Weapon(Attacker.Weapon);
				// End:0x1B0
				if(__NFUN_132__(__NFUN_114__(p2weap, none), __NFUN_150__(int(p2weap.ViolenceRank), p2weap.3)))
				{
					// End:0x1AD
					if(__NFUN_129__(CheckToGoKilling()))
					{
						// End:0x1AD
						if(__NFUN_176__(__NFUN_195__(), 0.5000000))
						{
							GetMoreAngry(__NFUN_171__(MyPawn.Temper, 0.5000000));
							SaveAttackerData();
							Dir = __NFUN_216__(LastAttackerPos, MyPawn.Location);
							Dist = __NFUN_174__(P2Weapon(MyPawn.Weapon).MinRange, __NFUN_174__(__NFUN_171__(float(2), Attacker.CollisionRadius), float(__NFUN_144__(60, int(p2weap.ViolenceRank)))));
							checkpoint = __NFUN_216__(MyPawn.Location, __NFUN_213__(Dist, __NFUN_226__(Dir)));
							GetMovePointOrHugWalls(checkpoint, MyPawn.Location, UseSafeRangeMin, true);
							SetEndPoint(checkpoint, 70.0000000);
							SetNextState(GetAggressiveState());
							bStraightPath = UseStraightPath();
							MyPawn.SetMood(0, 1.0000000);
							GotoStateSave('RunToTargetIgnoreAll');
							StateChange = 1;
							return;
						}
					}					
				}
				else
				{
					GoKilling();
					StateChange = 1;
					return;
				}				
			}
			else
			{
				GoKilling();
				StateChange = 1;
				return;
			}
		}
	}
	return;
}
