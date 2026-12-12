Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.WaitForNewThrow.CheckForNearHero'
function CheckForNearHero()
{
	local byte StateChange;

	// End:0x6F
	if(__NFUN_130__(__NFUN_119__(Hero, none), __NFUN_132__(__NFUN_177__(__NFUN_225__(__NFUN_216__(MyPawn.Location, Hero.Location)), float(__NFUN_144__(2, 450))), __NFUN_129__(__NFUN_548__(MyPawn.Location, Hero.Location)))))
	{
		GoToHero(, StateChange);
	}
	return;
}
