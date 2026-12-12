Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.RifleWeapon.PostBeginPlay'
function PostBeginPlay()
{
	super(P2Weapon).PostBeginPlay();
	// End:0x3C
	if(__NFUN_130__(__NFUN_119__(FPSPawn(Instigator), none), __NFUN_129__(FPSPawn(Instigator).bPlayer)))
	{
		TraceAccuracy = BotTraceAccuracy;
	}
	// End:0x89
	if(__NFUN_130__(P2GameInfoSingle(Level.Game).VerifySeqTime(), Pawn(Owner).Controller.bIsPlayer))
	{
		default.TraceAccuracy = ZoomedTraceAccuracy;
	}
	return;
}
