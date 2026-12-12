Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.LabMonkeyController.Possess'
function Possess()
{
	local @NULL aPawn;

	super(Controller).Possess(aPawn);
	LabMonkey = LabMonkey(aPawn);
	// End:0x4D
	if(__NFUN_114__(LabMonkey, none))
	{
		LogDebug("ERROR: LabMonkey Pawn not found");
	}
	// End:0xA4
	if(__NFUN_119__(LabMonkey, none))
	{
		// End:0x85
		foreach __NFUN_304__(Class'Engine.PathNode', PistolRackNode, LabMonkey.PistolRackNodeTag)
		{
			// End:0x84
			if(__NFUN_119__(PistolRackNode, none))
			{
				// End:0x85
				break;
			}			
		}		
		LabMonkey.__NFUN_3970__(2);
		LabMonkey.LabMonkeyController = self;
	}
	// End:0xD6
	if(__NFUN_114__(PistolRackNode, none))
	{
		LogDebug("ERROR: PistolRackNode not found");
	}
	AddTimer(RandRange(IdleDialogInterval.Min, IdleDialogInterval.Max), 'PlayIdleSound', true);
	__NFUN_280__(0.1000000, false);
	return;
}
