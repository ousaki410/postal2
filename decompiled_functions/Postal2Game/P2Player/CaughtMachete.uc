Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.CaughtMachete'
function CaughtMachete()
{
	// End:0x72
	if(__NFUN_129__(bStillTalking))
	{
		SayTime = 0.0000000;
		// End:0x49
		if(__NFUN_178__(__NFUN_195__(), SayThingsOnCatch))
		{
			DelayedSaySound = DudeMacheteCatch[__NFUN_167__(DudeMacheteCatch.Length)];
			SayTime = 0.8000000;
			bWaitingToTalk = true;
		}
		// End:0x72
		if(__NFUN_132__(__NFUN_177__(SayTime, float(0)), bWaitingToTalk))
		{
			__NFUN_280__(SayTime, false);
			bStillTalking = true;
		}
	}
	return;
}
