Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerRadioPowerupInv.Activated.ToggleCommand'
function ToggleCommand()
{
	// End:0x23
	if(__NFUN_154__(int(PartnerState), int(1)))
	{
		MakeCommand(2);
		PartnerState = 2;		
	}
	else
	{
		// End:0x43
		if(__NFUN_154__(int(PartnerState), int(2)))
		{
			MakeCommand(1);
			PartnerState = 1;
		}
	}
	return;
}
