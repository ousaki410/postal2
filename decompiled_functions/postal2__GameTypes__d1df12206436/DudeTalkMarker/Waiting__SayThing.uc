Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudeTalkMarker.Waiting.SayThing'
function SayThing()
{
	local int i;

	__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " say thing "), string(Owner)));
	// End:0x1B0
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_151__(DudeSaying.Length, 0), __NFUN_119__(AWPlayer(Owner), none)), __NFUN_119__(AWPlayer(Owner).Pawn, none)), __NFUN_151__(AWPlayer(Owner).Pawn.Health, 0)))
	{
		// End:0x1A6
		if(__NFUN_129__(AWPlayer(Owner).bStillTalking))
		{
			i = __NFUN_167__(DudeSaying.Length);
			__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " num of sounds "), string(DudeSaying.Length)), " pick num "), string(i)));
			usepawn = P2Pawn(AWPlayer(Owner).Pawn);
			usepawn.__NFUN_264__(DudeSaying[i], 5, UseVolume, false, UseRadius, usepawn.VoicePitch);
			AWPlayer(Owner).bStillTalking = true;
			usetime = __NFUN_172__(usepawn.GetSoundDuration(DudeSaying[i]), usepawn.VoicePitch);
			__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " say time "), string(usetime)));
			AWPlayer(Owner).__NFUN_280__(usetime, false);			
		}
		else
		{
			__NFUN_113__(__NFUN_284__(), 'QuickWait');
		}
	}
	return;
}
