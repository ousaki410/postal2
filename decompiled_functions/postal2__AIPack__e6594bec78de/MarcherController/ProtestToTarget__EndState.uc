Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.MarcherController.ProtestToTarget.EndState'
function EndState()
{
	super.EndState();
	MyPawn.SetProtesting(false);
	MyPawn.DropBoltons(MyPawn.Velocity);
	// End:0x5E
	if(__NFUN_119__(MyProtestInfo, none))
	{
		MyProtestInfo.DisruptGroup(self, Attacker, InterestPawn, bTriggeredAttack);
	}
	// End:0x101
	if(__NFUN_130__(__NFUN_119__(Pawn.Weapon, none), __NFUN_119__(Pawn.Weapon.ThirdPersonActor, none)))
	{
		Pawn.Weapon.ThirdPersonActor.SetRelativeLocation(Pawn.Weapon.ThirdPersonRelativeLocation);
		Pawn.Weapon.ThirdPersonActor.SetRelativeRotation(Pawn.Weapon.ThirdPersonRelativeRotation);
	}
	return;
}
