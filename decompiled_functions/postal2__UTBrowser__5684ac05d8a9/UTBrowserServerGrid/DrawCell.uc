Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTBrowserServerGrid.DrawCell'
function DrawCell()
{
	local @NULL C;

	switch(Column)
	{
		// End:0x40
		case Ver:
			Column.ClipText(C, X, Y, string(List.GameVer));
			// End:0x17A
			break;
		// End:0xFF
		case ngStats:
			// End:0xC2
			if(UTBrowserServerList(List).bNGWorldStats)
			{
				// End:0x9C
				if(UTBrowserServerList(List).bNGWorldStatsActive)
				{
					Column.ClipText(C, X, Y, ActiveText);					
				}
				else
				{
					Column.ClipText(C, X, Y, InactiveText);
				}				
			}
			else
			{
				// End:0xFC
				if(UTBrowserServerList(List).bNGWorldStatsActive)
				{
					Column.ClipText(C, X, Y, EnabledText);
				}
			}
			// End:0x17A
			break;
		// End:0x155
		case Password:
			// End:0x152
			if(__NFUN_123__(UTBrowserServerList(List).PasswordRequired, ""))
			{
				Column.ClipText(C, X, Y, UTBrowserServerList(List).PasswordRequired);
			}
			// End:0x17A
			break;
		// End:0xFFFF
		default:
			super.DrawCell(C, X, Y, Column, List);
			// End:0x17A
			break;
			break;
	}
	return;
}
