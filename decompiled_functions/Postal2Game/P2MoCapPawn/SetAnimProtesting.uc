Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.SetAnimProtesting'
simulated function SetAnimProtesting()
{
	WalkingPct = default.WalkingPct;
	MovementPct = ProtestingPct;
	TurnLeftAnim = 's_protest';
	TurnRightAnim = 's_protest';
	MovementAnims[0] = 's_protest';
	MovementAnims[1] = 's_protest';
	MovementAnims[2] = 's_protest';
	MovementAnims[3] = 's_protest';
	return;
}
