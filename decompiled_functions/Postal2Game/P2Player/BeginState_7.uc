Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.PlayerWatchRocket.BeginState'
function BeginState()
{
	super.BeginState();
	MyPawn.StopAcc();
	PlayerMoveX = 0.0000000;
	PlayerMoveY = 0.0000000;
	// End:0x71
	if(__NFUN_132__(__NFUN_114__(P2Weapon(MyPawn.Weapon), none), __NFUN_151__(int(P2Weapon(MyPawn.Weapon).ViolenceRank), 0)))
	{
		ToggleToHands(true);
	}
	return;
}
