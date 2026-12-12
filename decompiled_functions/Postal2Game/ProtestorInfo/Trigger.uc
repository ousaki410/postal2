Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.ProtestorInfo.Trigger'
function Trigger()
{
	local @NULL Other;

	// End:0x76
	if(__NFUN_151__(PawnList.Length, 0))
	{
		checkpawn = PawnList[0];
		CheckCont = PersonController(checkpawn.Controller);
		// End:0x76
		if(__NFUN_119__(CheckCont, none))
		{
			keepp = CheckCont.GetRandomPlayer();
			DisruptGroup(none, keepp.MyPawn, keepp.MyPawn, true);
		}
	}
	return;
}
