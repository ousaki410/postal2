Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.PreTeleportWithPlayer'
function PreTeleportWithPlayer()
{
	local @NULL Info;

	super.PreTeleportWithPlayer(Info, PlayerPawn);
	// End:0x53
	if(__NFUN_132__(__NFUN_130__(__NFUN_119__(Attacker, none), Attacker.bPlayer), MyPawn.bPlayerIsEnemy))
	{
		Info.bPlayerIsEnemy = true;		
	}
	else
	{
		Info.bPlayerIsEnemy = false;
	}
	Info.bPlayerIsFriend = MyPawn.bPlayerIsFriend;
	// End:0xD5
	if(__NFUN_119__(MyPawn.myHead, none))
	{
		Info.HeadSkin = MyPawn.myHead.Skins[0];
		Info.HeadMesh = MyPawn.myHead.Mesh;
	}
	return;
}
