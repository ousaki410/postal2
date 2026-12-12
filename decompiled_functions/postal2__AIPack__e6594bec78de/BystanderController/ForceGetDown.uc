Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.ForceGetDown'
function ForceGetDown()
{
	local @NULL Shouter;

	// End:0x19C
	if(__NFUN_130__(__NFUN_154__(int(MyPawn.Physics), int(1)), __NFUN_114__(MyPawn.MyBodyFire, none)))
	{
		// End:0x19C
		if(CanSeePawn(Shouter, MyPawn))
		{
			// End:0x55
			if(__NFUN_281__('LegMotionToTarget'))
			{
				bPreserveMotionValues = true;
			}
			Focus = Shouter;
			// End:0x88
			if(__NFUN_130__(__NFUN_119__(Attacker, none), Attacker.HasPantsDown()))
			{
				StrategicSideStep();				
			}
			else
			{
				// End:0x17E
				if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_114__(Attacker, none), __NFUN_119__(AttackingShouter, none)), FPSPawn(AttackingShouter).bPlayer), __NFUN_129__(SameGang(FPSPawn(Shouter)))), MyPawn.bHasViolentWeapon), __NFUN_132__(__NFUN_129__(P2Pawn(Shouter).bAuthorityFigure), __NFUN_130__(__NFUN_119__(PersonController(Shouter.Controller), none), __NFUN_114__(PersonController(Shouter.Controller).Attacker, MyPawn)))))
				{
					SetAttacker(FPSPawn(Shouter));
					SetNextState('AssessAttacker');
					// End:0x170
					if(__NFUN_281__('LegMotionToTarget'))
					{
						bPreserveMotionValues = true;
					}
					GotoStateSave('ConfusedByDanger');					
				}
				else
				{
					// End:0x191
					if(__NFUN_281__('LegMotionToTarget'))
					{
						bPreserveMotionValues = true;
					}
					GotoStateSave('DecideToGetDown');
				}
			}
		}
	}
	return;
}
