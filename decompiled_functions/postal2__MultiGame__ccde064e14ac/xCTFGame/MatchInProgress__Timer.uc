Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.xCTFGame.MatchInProgress.Timer'
function Timer()
{
	super.Timer();
	// End:0x3A
	if(__NFUN_132__(__NFUN_114__(GameRedFlag, none), GameRedFlag.bDeleteMe))
	{
		// End:0x39
		foreach __NFUN_313__(Class'MultiGame.RedFlag', GameRedFlag)
		{
			// End:0x39
			break;			
		}		
	}
	// End:0x6E
	if(__NFUN_132__(__NFUN_114__(GameBlueFlag, none), GameBlueFlag.bDeleteMe))
	{
		// End:0x6D
		foreach __NFUN_313__(Class'MultiGame.BlueFlag', GameBlueFlag)
		{
			// End:0x6D
			break;			
		}		
	}
	// End:0xA2
	if(__NFUN_119__(GameRedFlag, none))
	{
		GameReplicationInfo.FlagPos[0] = GameRedFlag.Position().Location;
	}
	// End:0xD6
	if(__NFUN_119__(GameBlueFlag, none))
	{
		GameReplicationInfo.FlagPos[1] = GameBlueFlag.Position().Location;
	}
	return;
}
