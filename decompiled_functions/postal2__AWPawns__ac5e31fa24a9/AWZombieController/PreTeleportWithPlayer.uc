Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.PreTeleportWithPlayer'
function PreTeleportWithPlayer()
{
	local @NULL Info;

	super.PreTeleportWithPlayer(Info, PlayerPawn);
	// End:0x53
	if(__NFUN_132__(__NFUN_130__(__NFUN_119__(Attacker, none), Attacker.bPlayer), ZPawn.bPlayerIsEnemy))
	{
		Info.bPlayerIsEnemy = true;		
	}
	else
	{
		Info.bPlayerIsEnemy = false;
	}
	Info.bPlayerIsFriend = ZPawn.bPlayerIsFriend;
	// End:0xED
	if(__NFUN_130__(__NFUN_119__(Hero, none), Hero.bPlayer))
	{
		Info.bPlayerIsHero = true;
		// End:0xED
		if(__NFUN_177__(__NFUN_225__(Info.offset), Class'Postal2Game.Telepad'.default.TravelRadius))
		{
			Info.offset = __NFUN_213__(Class'Postal2Game.Telepad'.default.TravelRadius, __NFUN_226__(Info.offset));
		}
	}
	return;
}
