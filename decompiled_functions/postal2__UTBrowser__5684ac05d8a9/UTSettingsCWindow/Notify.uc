Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTSettingsCWindow.Notify'
function Notify()
{
	local @NULL C;

	// End:0x0D
	if(__NFUN_129__(Initialized))
	{
		return;
	}
	super.Notify(C, E);
	switch(E)
	{
		// End:0x58
		case 1:
			switch(C)
			{
				// End:0x41
				case ReadyCheck:
					ReadyChanged();
					// End:0x55
					break;
				// End:0x52
				case ForceRespawnCheck:
					ForceRespawnChanged();
					// End:0x55
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x5B
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
