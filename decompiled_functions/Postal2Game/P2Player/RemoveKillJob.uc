Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.RemoveKillJob'
function RemoveKillJob()
{
	local name MatchTag;

	removed = -1;
	// End:0xC4
	if(__NFUN_255__(MatchTag, 'None'))
	{
		i = 0;
		J0x21:

		// End:0xC1 [Loop If]
		if(__NFUN_150__(i, KillJobs.Length))
		{
			// End:0xB7
			if(__NFUN_132__(__NFUN_130__(__NFUN_119__(KillJobs[i].BossPawn, none), __NFUN_254__(KillJobs[i].BossPawn.Tag, MatchTag)), __NFUN_130__(__NFUN_119__(KillJobs[i].KillTrigger, none), __NFUN_254__(KillJobs[i].KillTrigger.Tag, MatchTag))))
			{
				removed = i;
				// [Explicit Break]
				goto J0xC1;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x21;
		}
		J0xC1:
		
	}
	else
	{
		// End:0xDF
		if(__NFUN_150__(RemoveMe, KillJobs.Length))
		{
			removed = RemoveMe;
		}
	}
	// End:0xF3
	if(__NFUN_154__(removed, -1))
	{
		return false;		
	}
	else
	{
		KillJobs.Remove(removed, 1);
		return true;
	}
	return;
}
