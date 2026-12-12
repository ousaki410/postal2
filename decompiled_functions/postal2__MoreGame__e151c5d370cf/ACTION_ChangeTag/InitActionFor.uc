Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ACTION_ChangeTag.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x46
	if(__NFUN_255__(ChangeFrom, 'None'))
	{
		// End:0x42
		foreach C.__NFUN_304__(Class'Engine.Actor', A, ChangeFrom)
		{
			A.Tag = ChangeTo;			
		}				
	}
	else
	{
		// End:0x7A
		if(__NFUN_119__(C.Pawn, none))
		{
			C.Pawn.Tag = ChangeTo;			
		}
		else
		{
			__NFUN_232__("Attempted to change no pawn's tag!");
		}
	}
	return false;
	return;
}
