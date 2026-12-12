Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.VerifySeqTime'
function VerifySeqTime()
{
	local bool bUpdate;

	// End:0x18
	if(__NFUN_130__(InNightmareMode(), __NFUN_129__(InCustomMode())))
	{
		return false;
	}
	// End:0x64
	if(bUpdate)
	{
		InfoSeqTime = int(ConsoleCommand(__NFUN_168__("get ", "Postal2Game.P2GameInfoSingle InfoSeqTime")));		
	}
	else
	{
		bEStartCheck = true;
	}
	// End:0xCB
	if(__NFUN_132__(__NFUN_129__(bEStartCheck), __NFUN_130__(__NFUN_119__(TheGameState, none), TheGameState.bEGameStart)))
	{
		bverified = SeqTimeVerified();
		// End:0xC1
		if(__NFUN_130__(bverified, __NFUN_129__(FinallyOver())))
		{
			RecordEnding();
		}
		return bverified;		
	}
	else
	{
		return false;
	}
	return;
}
