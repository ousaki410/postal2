Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.GBMessage3.GetString'
static function GetString()
{
	local @NULL P;

	// End:0x9E
	if(__NFUN_130__(__NFUN_130__(__NFUN_154__(int(P.Level.NetMode), int(NM_ListenServer)), __NFUN_154__(int(P.Role), int(ROLE_Authority))), __NFUN_119__(Viewport(P.Player), none)))
	{
		usescore = int(__NFUN_171__(MpPawn(P.Pawn).FlavinMult, __NFUN_171__(float(100), P.PlayerReplicationInfo.Score)));		
	}
	else
	{
		usescore = int(__NFUN_171__(MpPawn(P.Pawn).FlavinMult, __NFUN_171__(float(100), __NFUN_175__(P.PlayerReplicationInfo.Score, float(1)))));
	}
	return __NFUN_168__(__NFUN_168__(default.GrabbedABagString1, string(usescore)), default.GrabbedABagString2);
	return;
}
