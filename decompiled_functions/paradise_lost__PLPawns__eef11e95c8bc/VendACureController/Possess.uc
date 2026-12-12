Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.VendACureController.Possess'
function Possess()
{
	local @NULL aPawn;

	super(Controller).Possess(aPawn);
	// End:0x2B
	if(__NFUN_119__(VendACurePawn(aPawn), none))
	{
		VendACure = VendACurePawn(aPawn);
	}
	PopulatePatrolNodeList();
	// End:0xD6
	if(__NFUN_119__(VendACure, none))
	{
		VendACure.__NFUN_3970__(2);
		VendACure.VendACureController = self;
		switch(VendACure.PawnInitialState)
		{
			// End:0x83
			case 1:
				AddTimer(0.1000000, 'InitialStateAttackPlayer', false);
				// End:0xD3
				break;
			// End:0x88
			case 12:
			// End:0x97
			case 4:
				__NFUN_113__('HoldPosition');
				// End:0xD3
				break;
			// End:0xB0
			case 14:
				AddTimer(0.1000000, 'WatchPlayer', false);
				// End:0xD3
				break;
			// End:0xC9
			case 22:
				AddTimer(0.1000000, 'InitialStateAttackTag', false);
				// End:0xD3
				break;
			// End:0xFFFF
			default:
				__NFUN_113__('Idle');
				break;
		}		
	}
	else
	{
		LogDebug("ERROR: VendACurePawn not found");
	}
	return;
}
