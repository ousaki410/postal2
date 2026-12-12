Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.Logout'
function Logout()
{
	local @NULL Exiting;

	bMessage = true;
	// End:0x86
	if(__NFUN_119__(PlayerController(Exiting), none))
	{
		// End:0x4D
		if(AccessControl.AdminLogout(PlayerController(Exiting)))
		{
			AccessControl.AdminExited(PlayerController(Exiting));
		}
		// End:0x7F
		if(PlayerController(Exiting).PlayerReplicationInfo.bOnlySpectator)
		{
			bMessage = false;
			__NFUN_166__(NumSpectators);			
		}
		else
		{
			__NFUN_166__(NumPlayers);
		}
	}
	// End:0xE0
	if(__NFUN_130__(bMessage, __NFUN_132__(__NFUN_154__(int(Level.NetMode), int(NM_DedicatedServer)), __NFUN_154__(int(Level.NetMode), int(NM_ListenServer)))))
	{
		BroadcastLocalizedMessage(GameMessageClass, 4, Exiting.PlayerReplicationInfo);
	}
	// End:0x108
	if(__NFUN_119__(GameStats, none))
	{
		GameStats.DisconnectEvent(Exiting.PlayerReplicationInfo);
	}
	return;
}
