Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.VendACureController.DeActivate.BeginState'
function BeginState()
{
	LogDebug("Entered Deactivate state...");
	Focus = none;
	FocalPoint = __NFUN_215__(Pawn.Location, __NFUN_212__(Vector(Pawn.GetViewRotation()), float(256)));
	VendACure.SetMood(5, 1.0000000);
	VendACure.__NFUN_113__('Shutdown');
	// End:0x94
	if(__NFUN_119__(Enemy, none))
	{
		PlayDeactivationSound();		
	}
	else
	{
		PlayThanksSound();
	}
	Pawn.TriggerEvent(Pawn.Event, Pawn, Pawn);
	return;
}
