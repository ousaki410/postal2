Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.LabMonkeyController.Timer'
function Timer()
{
	// End:0x2D
	foreach __NFUN_313__(Class'Engine.Pawn', PostalDude)
	{
		// End:0x2C
		if(__NFUN_119__(PlayerController(PostalDude.Controller), none))
		{
			// End:0x2D
			break;
		}		
	}	
	// End:0x4D
	foreach __NFUN_313__(Class'PLPawns.PLFormationManager', FormationManager)
	{
		// End:0x4C
		if(__NFUN_119__(FormationManager, none))
		{
			// End:0x4D
			break;
		}		
	}	
	// End:0x67
	if(__NFUN_114__(FormationManager, none))
	{
		FormationManager = __NFUN_278__(Class'PLPawns.LabMonkeyFormationManager');
	}
	// End:0x9E
	if(__NFUN_114__(FormationManager, none))
	{
		LogDebug("ERROR: Formation Manager not found");
		return;
	}
	// End:0xCF
	if(__NFUN_114__(PostalDude, none))
	{
		LogDebug("ERROR: Postal Dude not found");
		return;
	}
	// End:0x113
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(FormationManager, none), __NFUN_119__(PostalDude, none)), __NFUN_119__(LabMonkey, none)))
	{
		FormationAnchor = FormationManager.GetFormationAnchor(LabMonkey, PostalDude);
	}
	__NFUN_113__('Idle');
	return;
}
