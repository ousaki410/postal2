Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:359 Names Offset:64 Exports Count:332 Exports Offset:147519 Imports Count:165 Imports Offset:146058
GUID:6F89197A4565C3B294270EACF71B771B
Generations Count:1
Performing command: 'obj decompile PostalArcade.ArcadePawnSpawner.DoSpawn'
function DoSpawn()
{
	local @NULL EndTrace;

	// End:0x13
	if(__NFUN_129__(bSpawnWhenNotSeen))
	{
		super(Spawner).DoSpawn();
		return;
	}
	// End:0x4C
	if(__NFUN_114__(Player, none))
	{
		// End:0x4B
		foreach __NFUN_304__(Class'Postal2Game.P2Pawn', Player)
		{
			// End:0x4A
			if(__NFUN_119__(PlayerController(Player.Controller), none))
			{
				// End:0x4B
				break;
			}			
		}		
	}
	// End:0xD3
	if(__NFUN_119__(Player, none))
	{
		StartTrace = __NFUN_215__(Player.Location, Player.EyePosition());
		EndTrace = __NFUN_215__(StartTrace, __NFUN_212__(Vector(Rotator(__NFUN_216__(Location, Player.Location))), __NFUN_225__(__NFUN_216__(Location, Player.Location))));
		// End:0xD3
		if(__NFUN_129__(__NFUN_548__(EndTrace, StartTrace)))
		{
			super(Spawner).DoSpawn();
		}
	}
	return;
}
