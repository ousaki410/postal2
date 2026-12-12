Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.BroadcastHandler.AllowsBroadcast'
function AllowsBroadcast()
{
	local @NULL broadcaster;

	// End:0x85
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(bMuteSpectators, __NFUN_119__(PlayerController(broadcaster), none)), __NFUN_129__(PlayerController(broadcaster).PlayerReplicationInfo.bAdmin)), __NFUN_132__(PlayerController(broadcaster).PlayerReplicationInfo.bOnlySpectator, PlayerController(broadcaster).PlayerReplicationInfo.bOutOfLives)))
	{
		return false;
	}
	__NFUN_161__(SentText, Len);
	return __NFUN_132__(__NFUN_119__(Level.Pauser, none), __NFUN_150__(SentText, 400));
	return;
}
