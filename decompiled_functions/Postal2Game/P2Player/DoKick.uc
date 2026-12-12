Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.DoKick'
exec function DoKick()
{
	// End:0x16
	if(__NFUN_119__(Level.Pauser, none))
	{
		return;
	}
	// End:0x77
	if(__NFUN_130__(__NFUN_119__(P2Pawn(Pawn), none), __NFUN_119__(P2Pawn(Pawn).MyFoot, none)))
	{
		P2Pawn(Pawn).StopAcc();
		P2Pawn(Pawn).MyFoot.Fire(1.0000000);
	}
	return;
}
