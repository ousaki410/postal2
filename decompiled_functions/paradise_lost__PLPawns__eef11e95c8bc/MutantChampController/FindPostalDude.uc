Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MutantChampController.FindPostalDude'
function FindPostalDude()
{
	local @NULL Pawn;

	// End:0x50
	foreach __NFUN_313__(Class'Engine.Pawn', Pawn)
	{
		// End:0x4F
		if(__NFUN_130__(__NFUN_119__(Pawn.Controller, none), Pawn.Controller.bIsPlayer))
		{
			PostalDude = Pawn;
			// End:0x50
			break;
		}		
	}	
	// End:0x7E
	if(__NFUN_119__(PostalDude, none))
	{
		RemoveTimerByID('FindPostalDude');
		AddTimer(FireballCooldown, 'EnableFireball', false);
		DecideNextMove();
	}
	return;
}
