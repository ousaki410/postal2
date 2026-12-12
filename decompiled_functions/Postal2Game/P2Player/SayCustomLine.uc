Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.SayCustomLine'
function SayCustomLine()
{
	local @NULL SayMe;

	// End:0x65
	if(__NFUN_129__(bStillTalking))
	{
		SayTime = 0.0000000;
		DelayedSaySound = SayMe;
		SayTime = GetSoundDuration(SayMe);
		bWaitingToTalk = true;
		// End:0x63
		if(__NFUN_132__(__NFUN_177__(SayTime, float(0)), bWaitingToTalk))
		{
			__NFUN_280__(SayTime, false);
			bStillTalking = true;
		}
		return true;
	}
	return false;
	return;
}
