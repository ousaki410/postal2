Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.TakeALeak.EndState'
function EndState()
{
	MyPawn.ChangePhysicsAnimUpdate(true);
	MyPawn.ChangeAnimation();
	MyPawn.SetMood(0, 1.0000000);
	// End:0xAE
	if(__NFUN_119__(NPCUrethraWeapon(Pawn.Weapon), none))
	{
		NPCUrethraWeapon(Pawn.Weapon).bFinishPissing = true;
		NPCUrethraWeapon(Pawn.Weapon).ForceEndFire();
		NPCUrethraWeapon(Pawn.Weapon).__NFUN_113__('DownWeapon');
		SwitchToHands();
	}
	return;
}
