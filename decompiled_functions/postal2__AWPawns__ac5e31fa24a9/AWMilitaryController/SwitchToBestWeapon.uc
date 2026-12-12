Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWMilitaryController.SwitchToBestWeapon'
exec function SwitchToBestWeapon()
{
	// End:0x61
	if(__NFUN_129__(AWPerson(MyPawn).bMissingLimbs))
	{
		// End:0x5E
		if(__NFUN_132__(__NFUN_114__(P2Weapon(Pawn.Weapon), none), __NFUN_152__(int(P2Weapon(Pawn.Weapon).ViolenceRank), 0)))
		{
			super(PersonController).SwitchToBestWeapon();
		}		
	}
	else
	{
		DoDeathCrawlAway(true);
	}
	return;
}
