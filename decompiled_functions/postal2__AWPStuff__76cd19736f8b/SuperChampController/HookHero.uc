Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.SuperChampController.HookHero'
function HookHero()
{
	local @NULL NewHero;

	// End:0x5C
	if(__NFUN_119__(NewHero, Hero))
	{
		super(AnimalController).HookHero(NewHero);
		// End:0x5C
		if(__NFUN_114__(NewHero, Hero))
		{
			MyPawn.bCanTeleportWithPlayer = false;
			ChangeHeroLove(130, 0);
			MyPawn.bKeepForMovie = true;
			Worked = 1;
		}
	}
	ProspectiveHero = none;
	return;
}
