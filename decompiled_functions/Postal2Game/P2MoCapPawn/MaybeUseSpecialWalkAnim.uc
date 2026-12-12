Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.MaybeUseSpecialWalkAnim'
simulated function MaybeUseSpecialWalkAnim()
{
	local name SpecialWalkAnim;

	SetAnimWalking();
	// End:0x73
	if(__NFUN_130__(__NFUN_255__(SpecialWalkAnim, 'None'), __NFUN_154__(int(mood), int(0))))
	{
		TurnLeftAnim = SpecialWalkAnim;
		TurnRightAnim = SpecialWalkAnim;
		MovementAnims[0] = SpecialWalkAnim;
		MovementAnims[1] = SpecialWalkAnim;
		MovementAnims[2] = SpecialWalkAnim;
		MovementAnims[3] = SpecialWalkAnim;
	}
	return;
}
