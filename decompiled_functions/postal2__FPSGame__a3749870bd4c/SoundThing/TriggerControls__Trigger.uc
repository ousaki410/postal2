Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.SoundThing.TriggerControls.Trigger'
function Trigger()
{
	local @NULL Other;

	// End:0x14
	if(__NFUN_129__(bRunning))
	{
		TurnOn();		
	}
	else
	{
		TurnOff();
	}
	return;
}
