Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.AccessControl.Kick'
function Kick()
{
	local string S;

	// End:0x11D
	foreach __NFUN_313__(Class'Engine.PlayerController', P)
	{
		// End:0x11C
		if(__NFUN_130__(__NFUN_130__(__NFUN_124__(P.PlayerReplicationInfo.PlayerName, S), __NFUN_119__(NetConnection(P.Player), none)), __NFUN_129__(IsAdmin(P))))
		{
			Timer();
			KickedPlayer = P;
			P.ProgressCommand("menu:kick", Localize("Errors", "ConnectLost", "Engine"), Localize("Errors", "Kicked", "Engine"));
			Level.Game.Logout(P);
			// End:0x110
			if(__NFUN_119__(P.Pawn, none))
			{
				P.Pawn.__NFUN_279__();
			}
			__NFUN_280__(2.0000000, false);			
			return;
		}		
	}	
	return;
}
