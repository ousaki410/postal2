Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ACTION_Notify.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	switch(NotifyType)
	{
		// End:0x40
		case 0:
			P2GameInfoSingle(C.Level.Game).TheGameState.bArrestPlayerInJail = true;
			// End:0x7F
			break;
		// End:0x79
		case 1:
			P2GameInfoSingle(C.Level.Game).TheGameState.bArrestPlayerInJail = false;
			// End:0x7F
			break;
		// End:0xFFFF
		default:
			// End:0x7F
			break;
			break;
	}
	return false;
	return;
}
