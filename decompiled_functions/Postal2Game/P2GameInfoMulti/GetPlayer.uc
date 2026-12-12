Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoMulti.GetPlayer'
function GetPlayer()
{
	local @NULL ReturnValue;

	con = Level.ControllerList;
	J0x14:

	// End:0x75 [Loop If]
	if(__NFUN_119__(con, none))
	{
		// End:0x5E
		if(__NFUN_130__(__NFUN_119__(P2Player(con), none), __NFUN_154__(int(con.Pawn.RemoteRole), int(ROLE_AutonomousProxy))))
		{
			return P2Player(con);
		}
		con = con.nextController;
		// [Loop Continue]
		goto J0x14;
	}
	return none;
	return;
}
