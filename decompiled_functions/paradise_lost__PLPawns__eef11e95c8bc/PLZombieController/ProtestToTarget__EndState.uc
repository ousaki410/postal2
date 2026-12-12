Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLZombieController.ProtestToTarget.EndState'
function EndState()
{
	super.EndState();
	ZPawn.SetProtesting(false);
	ZPawn.DropBoltons(ZPawn.Velocity);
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
