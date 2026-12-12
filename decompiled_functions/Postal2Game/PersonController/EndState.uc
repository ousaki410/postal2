Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.SmokeHere.EndState'
function EndState()
{
	local int i;

	MyPawn.ChangeAnimation();
	// End:0x98
	if(__NFUN_119__(MyPawn.TempBolton.part, none))
	{
		i = 0;
		J0x2F:

		// End:0x89 [Loop If]
		if(__NFUN_150__(i, MyPawn.TempBolton.part.Attached.Length))
		{
			MyPawn.TempBolton.part.Attached[i].__NFUN_279__();
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x2F;
		}
		MyPawn.DestroyTempBolton();
	}
	return;
}
