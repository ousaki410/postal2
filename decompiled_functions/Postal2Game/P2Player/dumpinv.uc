Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.dumpinv'
exec function dumpinv()
{
	local string S;

	// End:0x0D
	if(__NFUN_129__(DebugEnabled()))
	{
		return;
	}
	Inv = Pawn.Inventory;
	J0x21:

	// End:0x57 [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		S = __NFUN_168__(S, string(Inv));
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x21;
	}
	ClientMessage(S);
	return;
}
