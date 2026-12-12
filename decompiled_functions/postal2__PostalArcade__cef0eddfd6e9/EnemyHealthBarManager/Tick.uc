Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:359 Names Offset:64 Exports Count:332 Exports Offset:147519 Imports Count:165 Imports Offset:146058
GUID:6F89197A4565C3B294270EACF71B771B
Generations Count:1
Performing command: 'obj decompile PostalArcade.EnemyHealthBarManager.Tick'
simulated function Tick()
{
	local float DeltaTime;

	// End:0x29
	if(__NFUN_130__(__NFUN_130__(bShowHealthBar, __NFUN_119__(Player, none)), __NFUN_129__(HasHealthBarInteraction())))
	{
		AddHealthBarInteraction();
	}
	// End:0x68
	if(__NFUN_130__(__NFUN_130__(__NFUN_132__(__NFUN_114__(Enemy, none), __NFUN_152__(Enemy.Health, 0)), __NFUN_119__(Player, none)), HasHealthBarInteraction()))
	{
		RemoveHealthBarInteraction();
	}
	return;
}
