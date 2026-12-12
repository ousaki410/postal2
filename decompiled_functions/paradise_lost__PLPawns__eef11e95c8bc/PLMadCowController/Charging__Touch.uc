Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLMadCowController.Charging.Touch'
event Touch()
{
	local @NULL Other;

	// End:0x20
	if(Other.bWorldGeometry)
	{
		GotStunnedBy(Other);		
	}
	else
	{
		// End:0x3B
		if(__NFUN_119__(PLMadCowPawn(Other), none))
		{
			super(Actor).Touch(Other);
		}
	}
	return;
}
