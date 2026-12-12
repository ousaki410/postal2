Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.LavaSpewProjectile.Destroyed'
event Destroyed()
{
	// End:0x22
	if(__NFUN_119__(MyFire, none))
	{
		MyFire.__NFUN_113__('Fading');
		MyFire = none;
	}
	super(Actor).Destroyed();
	return;
}
