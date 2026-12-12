Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWDogController.Possess'
function Possess()
{
	local @NULL aPawn;

	super(AnimalController).Possess(aPawn);
	// End:0x37
	if(__NFUN_130__(__NFUN_255__(MyPawn.HeroTag, 'None'), __NFUN_114__(Hero, none)))
	{
		__NFUN_113__('HeroWaitStartup');
	}
	return;
}
