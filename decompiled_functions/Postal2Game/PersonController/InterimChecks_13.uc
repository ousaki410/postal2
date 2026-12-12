Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.DeathCrawlFromAttacker.InterimChecks'
function InterimChecks()
{
	// End:0x31
	if(__NFUN_119__(Attacker, none))
	{
		CurrentDist = __NFUN_225__(__NFUN_216__(Attacker.Location, MyPawn.Location));
	}
	// End:0x111
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Attacker, none), __NFUN_176__(CurrentDist, float(180))), __NFUN_114__(MyPawn.MyBodyChem, none)))
	{
		// End:0x10B
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Pawn(Attacker), none), WeaponTurnedToUs(Attacker, MyPawn)), __NFUN_119__(P2Weapon(Attacker.Weapon), none)), __NFUN_151__(int(P2Weapon(Attacker.Weapon).ViolenceRank), 0)))
		{
			// End:0xF3
			if(CanSeePawn(MyPawn, Attacker))
			{
				bPreserveMotionValues = true;
				GotoStateSave('PerformBegForLifeProne');
				return;				
			}
			else
			{
				bPreserveMotionValues = true;
				GotoStateSave('CowerInABall');
				return;
			}			
		}
		else
		{
			InterimSound();
		}
	}
	// End:0x174
	if(__NFUN_179__(__NFUN_174__(MyPawn.LastRenderTime, 1.0000000), Level.TimeSeconds))
	{
		DeadBodyMarkerHere.static.NotifyControllersStatic(Level, DeadBodyMarkerHere, none, MyPawn, DeadBodyMarkerHere.default.CollisionRadius, MyPawn.Location);
	}
	return;
}
