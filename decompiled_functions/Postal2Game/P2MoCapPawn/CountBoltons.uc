Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.CountBoltons'
function CountBoltons()
{
	local int ReturnValue;

	i = 0;
	J0x07:

	// End:0x5A [Loop If]
	if(__NFUN_150__(i, 8))
	{
		// End:0x33
		if(__NFUN_119__(Boltons[i].Mesh, none))
		{
			__NFUN_165__(Count);
			// [Explicit Continue]
			goto J0x50;
		}
		// End:0x50
		if(__NFUN_119__(Boltons[i].StaticMesh, none))
		{
			__NFUN_165__(Count);
		}
		J0x50:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return Count;
	return;
}
