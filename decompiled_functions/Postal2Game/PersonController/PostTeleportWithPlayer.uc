Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.PostTeleportWithPlayer'
function PostTeleportWithPlayer()
{
	local @NULL Info;

	super.PostTeleportWithPlayer(Info, PlayerPawn);
	// End:0x49
	if(Info.bPlayerIsEnemy)
	{
		// End:0x3E
		if(MyPawn.bHasViolentWeapon)
		{
			SetToAttackPlayer(PlayerPawn);			
		}
		else
		{
			SetToBeScaredOfPlayer(PlayerPawn);
		}
	}
	// End:0xA4
	if(__NFUN_119__(MyPawn.myHead, none))
	{
		MyPawn.myHead.Skins[0] = Info.HeadSkin;
		MyPawn.myHead.LinkMesh(Info.HeadMesh, false);
	}
	MyPawn.SetupDialog();
	return;
}
