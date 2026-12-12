Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.CatPawn.AlertPredator'
function AlertPredator()
{
	local @NULL acont;

	// End:0x4F
	foreach __NFUN_312__(Class'People.DogPawn', CheckP, 1024.0000000, Location)
	{
		acont = AnimalController(CheckP.Controller);
		// End:0x4E
		if(__NFUN_119__(acont, none))
		{
			acont.InvestigatePrey(self);
		}		
	}	
	return;
}
