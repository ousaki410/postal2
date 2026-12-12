Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.IsDiveAttackClear'
function IsDiveAttackClear()
{
	local bool ReturnValue;

	AirLocation = Pawn.Location;
	__NFUN_184__(AirLocation.Z, GetDiveKickJumpHeight());
	TraceDir = __NFUN_216__(GetDiveKickDest(), AirLocation);
	TraceLength = __NFUN_225__(TraceDir);
	i = 0;
	J0x4D:

	// End:0xC4 [Loop If]
	if(__NFUN_150__(i, DiveKickCollisionChecks.Length))
	{
		StartTrace = __NFUN_215__(AirLocation, Class'Postal2Extras.P2EMath'.static.GetOffset(Rotator(TraceDir), DiveKickCollisionChecks[i]));
		EndTrace = __NFUN_215__(StartTrace, __NFUN_212__(__NFUN_226__(TraceDir), TraceLength));
		// End:0xBA
		if(__NFUN_129__(__NFUN_548__(EndTrace, StartTrace)))
		{
			return false;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x4D;
	}
	return true;
	return;
}
