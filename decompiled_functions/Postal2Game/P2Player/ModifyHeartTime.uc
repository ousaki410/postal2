Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.ModifyHeartTime'
function ModifyHeartTime()
{
	local float DeltaTime;

	// End:0xE3
	if(__NFUN_119__(MyPawn, none))
	{
		// End:0xA8
		if(__NFUN_130__(__NFUN_177__(MyPawn.CrackAddictionTime, float(0)), __NFUN_178__(MyPawn.CrackAddictionTime, float(CrackHintTimes[__NFUN_147__(3, 1)]))))
		{
			AddictionLevel = __NFUN_172__(__NFUN_175__(float(CrackHintTimes[__NFUN_147__(3, 1)]), MyPawn.CrackAddictionTime), MyPawn.CrackAddictionTime);
			// End:0x92
			if(__NFUN_178__(__NFUN_195__(), AddictionLevel))
			{
				__NFUN_184__(HeartTime, __NFUN_171__(__NFUN_195__(), AddictionLevel));
			}
			__NFUN_184__(HeartScale, __NFUN_171__(DeltaTime, HeartScaleDelta));			
		}
		else
		{
			// End:0xE3
			if(__NFUN_132__(__NFUN_177__(CatnipUseTime, float(0)), __NFUN_177__(DualWieldUseTime, float(0))))
			{
				__NFUN_184__(HeartTime, __NFUN_171__(__NFUN_171__(__NFUN_175__(5.0000000, float(1)), HeartBeatSpeed), DeltaTime));
			}
		}
	}
	return;
}
