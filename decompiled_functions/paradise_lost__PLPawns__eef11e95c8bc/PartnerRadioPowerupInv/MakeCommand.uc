Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerRadioPowerupInv.MakeCommand'
function MakeCommand()
{
	local byte NewCommand;

	// End:0xD1
	if(__NFUN_119__(OurController, none))
	{
		// End:0x7D
		if(__NFUN_154__(int(NewCommand), int(2)))
		{
			// End:0x7C
			foreach __NFUN_321__(Class'Engine.NavigationPoint', N, 512.0000000, Owner.Location)
			{
				A = none;
				// End:0x6C
				foreach __NFUN_321__(Class'Engine.Actor', A, 128.0000000, N.Location)
				{
					// End:0x6C
					break;					
				}				
				// End:0x7B
				if(__NFUN_114__(A, none))
				{
					// End:0x7C
					break;
				}				
			}			
		}
		// End:0xAE
		if(__NFUN_119__(N, none))
		{
			OurController.ReceiveCommand(NewCommand, none, N.Location);			
		}
		else
		{
			OurController.ReceiveCommand(NewCommand, none, Owner.Location);
		}
	}
	return;
}
