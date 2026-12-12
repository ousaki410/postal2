Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ObeseBitchController.SetupLeapToDude'
function SetupLeapToDude()
{
	local @NULL LeapDir;

	LeapDir = __NFUN_216__(Pawn.Location, PostalDude.Location);
	LeapDir.Z = 0.0000000;
	LeapDestination = __NFUN_215__(PostalDude.Location, __NFUN_212__(__NFUN_226__(LeapDir), LeapToDudeOffset));
	// End:0x82
	if(CanLeapToPoint(LeapDestination, LeapToDudeSpeed))
	{
		bLeapToDude = true;
		bLeapToLedge = false;
		__NFUN_113__('LeapPrep');
	}
	return;
}
