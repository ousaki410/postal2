Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWDudePlayer.PostLoadGame'
event PostLoadGame()
{
	local @NULL mattrig;

	super(DudePlayer).PostLoadGame();
	// End:0x1F
	foreach __NFUN_304__(Class'Engine.MaterialTrigger', mattrig, 'HeadTexTrig')
	{
		// End:0x1F
		break;		
	}	
	// End:0x4D
	if(__NFUN_119__(mattrig, none))
	{
		mattrig.SetCurrentMaterialSwitch(AWDude(MyPawn).HasHeadInjury);
	}
	__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " restarting gary head effect?? "), string(AWDude(Pawn).GaryHeads)));
	// End:0xB9
	if(__NFUN_151__(AWDude(Pawn).GaryHeads, 0))
	{
		P2HUD(myHUD).DoGaryEffects();
	}
	return;
}
