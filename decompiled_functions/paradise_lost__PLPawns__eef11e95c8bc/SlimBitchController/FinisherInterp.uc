Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.SlimBitchController.FinisherInterp'
function FinisherInterp()
{
	local float DeltaTime;

	// End:0x67
	if(bFinisherInterp)
	{
		FinisherCurTime = __NFUN_244__(__NFUN_174__(FinisherCurTime, DeltaTime), FinisherDudeJumpTime);
		FinisherInterpLoc = __NFUN_215__(FinisherStart, __NFUN_212__(__NFUN_216__(FinisherEnd, FinisherStart), Class'Postal2Extras.P2EMath'.static.SineEaseIn(FinisherCurTime, FinisherDudeJumpTime)));
		PostalDude.__NFUN_267__(FinisherInterpLoc);
	}
	return;
}
