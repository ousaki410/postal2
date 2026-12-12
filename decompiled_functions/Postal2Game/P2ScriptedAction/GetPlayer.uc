Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2ScriptedAction.GetPlayer'
function GetPlayer()
{
	local @NULL C;

	iter = C.Level.ControllerList;
	J0x1D:

	// End:0x5D [Loop If]
	if(__NFUN_119__(iter, none))
	{
		Player = P2Player(iter);
		// End:0x46
		if(__NFUN_119__(Player, none))
		{
			// [Explicit Break]
			goto J0x5D;
		}
		iter = iter.nextController;
		// [Loop Continue]
		goto J0x1D;
	}
	J0x5D:

	return Player;
	return;
}
