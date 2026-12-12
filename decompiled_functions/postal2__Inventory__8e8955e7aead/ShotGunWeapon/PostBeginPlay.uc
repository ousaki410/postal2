Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ShotGunWeapon.PostBeginPlay'
function PostBeginPlay()
{
	local float diffoffset;

	super(P2DualWieldWeapon).PostBeginPlay();
	// End:0x8B
	if(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer))
	{
		TraceAccuracy = SPAccuracy;
		diffoffset = P2GameInfo(Level.Game).GetDifficultyOffset();
		// End:0x8B
		if(__NFUN_177__(diffoffset, float(0)))
		{
			__NFUN_161__(AI_BurstCountExtra, int(__NFUN_172__(diffoffset, float(2))));
		}
	}
	// End:0xDC
	if(__NFUN_130__(P2GameInfoSingle(Level.Game).VerifySeqTime(), Pawn(Owner).Controller.bIsPlayer))
	{
		ShotCountMaxForNotify = __NFUN_144__(ShotCountMaxForNotify, 2);
	}
	return;
}
