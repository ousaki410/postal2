Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.Strippers.GetAnimCheer'
simulated function GetAnimCheer()
{
	local name ReturnValue;

	rnd = __NFUN_167__(3);
	switch(rnd)
	{
		// End:0x1E
		case 0:
			return 's_cheer1';
			// End:0x3C
			break;
		// End:0x2B
		case 1:
			return 's_cheer2';
			// End:0x3C
			break;
		// End:0x39
		case 2:
			return 's_cheer3';
			// End:0x3C
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
