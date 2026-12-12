Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunny.SetAnimWalking'
simulated function SetAnimWalking()
{
	TurnLeftAnim = 'None';
	TurnRightAnim = 'None';
	BaseMovementRate = EasterBunnyController.HumiliationWalkSpeed;
	MovementAnims[0] = 's_walk1';
	MovementAnims[1] = 's_walk1';
	MovementAnims[2] = 's_walk1';
	MovementAnims[3] = 's_walk1';
	return;
}
