Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.FindEnemies'
function FindEnemies()
{
	local @NULL checkpawn;

	// End:0xAF
	foreach ZPawn.__NFUN_310__(Class'FPSGame.FPSPawn', checkpawn, 1000.0000000)
	{
		// End:0xAE
		if(__NFUN_130__(__NFUN_130__(__NFUN_151__(checkpawn.Health, 0), __NFUN_129__(__NFUN_132__(__NFUN_114__(LambController(checkpawn.Controller), none), __NFUN_114__(LambController(checkpawn.Controller).Hero, Hero)))), __NFUN_129__(checkpawn.bPlayerIsFriend)))
		{
			AttackThisNow(checkpawn,, StateChange);
			// End:0xAE
			if(__NFUN_154__(int(StateChange), 1))
			{				
				return;
			}
		}		
	}	
	return;
}
