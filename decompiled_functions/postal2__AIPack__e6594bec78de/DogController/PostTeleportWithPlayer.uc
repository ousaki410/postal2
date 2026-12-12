Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.PostTeleportWithPlayer'
function PostTeleportWithPlayer()
{
	local @NULL Info;

	super(LambController).PostTeleportWithPlayer(Info, PlayerPawn);
	// End:0x29
	if(Info.bPlayerIsEnemy)
	{
		SetToAttackPlayer(PlayerPawn);
	}
	// End:0x42
	if(Info.bPlayerIsHero)
	{
		HookHero(PlayerPawn);
	}
	HeroLove = 0;
	ChangeHeroLove(int(Info.FloatVal1), 30);
	CrapCount = int(Info.FloatVal2);
	return;
}
