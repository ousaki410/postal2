Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerGrid.DrawCell'
function DrawCell()
{
	local @NULL C;

	switch(Column)
	{
		// End:0x3E
		case Server:
			Column.ClipText(C, X, Y, List.HostName);
			// End:0x143
			break;
		// End:0x7E
		case GameType:
			// End:0x7B
			if(bShowGameTypes)
			{
				Column.ClipText(C, X, Y, List.GameType);
			}
			// End:0x143
			break;
		// End:0xB9
		case Ping:
			Column.ClipText(C, X, Y, string(int(List.Ping)));
			// End:0x143
			break;
		// End:0xF0
		case MapName:
			Column.ClipText(C, X, Y, List.MapDisplayName);
			// End:0x143
			break;
		// End:0x140
		case Players:
			Column.ClipText(C, X, Y, __NFUN_112__(__NFUN_112__(string(List.NumPlayers), "/"), string(List.MaxPlayers)));
			// End:0x143
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
