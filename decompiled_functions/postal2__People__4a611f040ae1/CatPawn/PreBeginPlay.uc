Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.CatPawn.PreBeginPlay'
function PreBeginPlay()
{
	super(Pawn).PreBeginPlay();
	// End:0x95
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).InClassicMode()), __NFUN_129__(P2GameInfoSingle(Level.Game).IsWeekend())))
	{
		AttackFreq = 0.0000000;
		DervishTimeMax = 0.0000000;
		// End:0x95
		if(__NFUN_114__(ControllerClass, Class'People.AWCatController'))
		{
			ControllerClass = Class'AIPack.CatController';
		}
	}
	return;
}
