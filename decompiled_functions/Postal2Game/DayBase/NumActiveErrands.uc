Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.DayBase.NumActiveErrands'
function NumActiveErrands()
{
	local int ReturnValue;

	// End:0x56
	if(__NFUN_154__(ActiveErrands, -1))
	{
		ActiveErrands = 0;
		i = 0;
		J0x1D:

		// End:0x56 [Loop If]
		if(__NFUN_150__(i, Errands.Length))
		{
			// End:0x4C
			if(Errands[i].IsActive())
			{
				__NFUN_165__(ActiveErrands);
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x1D;
		}
	}
	return ActiveErrands;
	return;
}
