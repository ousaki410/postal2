Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.SetAnimClimbing'
simulated function SetAnimClimbing()
{
	local name NewAnim;

	// End:0x34
	if(__NFUN_132__(__NFUN_114__(OnLadder, none), __NFUN_254__(OnLadder.ClimbingAnimation, 'None')))
	{
		NewAnim = GetAnimClimb();		
	}
	else
	{
		NewAnim = OnLadder.ClimbingAnimation;
	}
	i = 0;
	J0x4F:

	// End:0x76 [Loop If]
	if(__NFUN_150__(i, 4))
	{
		MovementAnims[i] = NewAnim;
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x4F;
	}
	TurnLeftAnim = NewAnim;
	TurnRightAnim = NewAnim;
	return;
}
