Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.PreTeleportWithPlayer'
function PreTeleportWithPlayer()
{
	local @NULL Info;

	super(LambController).PreTeleportWithPlayer(Info, PlayerPawn);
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
	// End:0xFA
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Hero, none), Hero.bPlayer), __NFUN_151__(HeroLove, 0)))
	{
		Info.bPlayerIsHero = true;
		// End:0xFA
		if(__NFUN_177__(__NFUN_225__(Info.offset), Class'Postal2Game.Telepad'.default.TravelRadius))
		{
			Info.offset = __NFUN_213__(Class'Postal2Game.Telepad'.default.TravelRadius, __NFUN_226__(Info.offset));
		}
	}
	Info.FloatVal1 = float(HeroLove);
	Info.FloatVal2 = float(CrapCount);
	return;
}
