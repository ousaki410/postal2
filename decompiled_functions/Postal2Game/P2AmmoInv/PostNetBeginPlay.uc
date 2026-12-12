Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2AmmoInv.PostNetBeginPlay'
simulated function PostNetBeginPlay()
{
	super(Actor).PostNetBeginPlay();
	// End:0x56
	if(__NFUN_130__(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)), __NFUN_151__(MaxAmmoMP, 0)))
	{
		MaxAmmo = MaxAmmoMP;
	}
	return;
}
