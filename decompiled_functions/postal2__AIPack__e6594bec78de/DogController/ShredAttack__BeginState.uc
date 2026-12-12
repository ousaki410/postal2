Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.ShredAttack.BeginState'
function BeginState()
{
	// End:0x4A
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Pawn(Attacker), none), __NFUN_152__(Attacker.Health, 0)), __NFUN_129__(Attacker.bDeleteMe)))
	{
		GotoStateSave('ShredDead');		
	}
	else
	{
		PrintThisState();
		// End:0x7D
		if(__NFUN_132__(__NFUN_114__(Attacker, none), Attacker.bDeleteMe))
		{
			GotoStateSave('Thinking');			
		}
		else
		{
			Focus = Attacker;
			MyPawn.PlayAttack1();
			MyPawn.StopAcc();
			bHurtTarget = false;
		}
	}
	return;
}
