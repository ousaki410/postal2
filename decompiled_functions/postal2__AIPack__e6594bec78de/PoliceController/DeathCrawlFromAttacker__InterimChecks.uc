Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.DeathCrawlFromAttacker.InterimChecks'
function InterimChecks()
{
	CurrentDist = __NFUN_225__(__NFUN_216__(Attacker.Location, MyPawn.Location));
	// End:0xB2
	if(__NFUN_176__(CurrentDist, float(180)))
	{
		// End:0x95
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Pawn(Attacker), none), WeaponTurnedToUs(Attacker, MyPawn)), __NFUN_151__(int(P2Weapon(Attacker.Weapon).ViolenceRank), 0)))
		{
			bPreserveMotionValues = true;
			GotoStateSave('CowerInABall');			
		}
		else
		{
			Say(MyPawn.myDialog.lSniveling);
		}
	}
	return;
}
