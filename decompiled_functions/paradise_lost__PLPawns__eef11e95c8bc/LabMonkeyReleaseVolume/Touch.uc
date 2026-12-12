Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.LabMonkeyReleaseVolume.Touch'
event Touch()
{
	local @NULL Other;

	// End:0x0B
	if(bNotifiedMonkeys)
	{
		return;
	}
	// End:0x54
	if(__NFUN_119__(LabMonkey(Other), none))
	{
		// End:0x4B
		foreach __NFUN_313__(Class'PLPawns.LabMonkeyController', LabMonkeyC)
		{
			// End:0x4A
			if(__NFUN_119__(LabMonkeyC, none))
			{
				LabMonkeyC.NotifyReleaseFromPostalDude(ExitPathNode);
			}			
		}		
		bNotifiedMonkeys = true;
	}
	return;
}
