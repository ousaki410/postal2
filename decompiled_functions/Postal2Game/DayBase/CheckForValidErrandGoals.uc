Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.DayBase.CheckForValidErrandGoals'
function CheckForValidErrandGoals()
{
	local int i;

	// End:0x2F
	if(__NFUN_154__(Errands.Length, 0))
	{
		__NFUN_232__("ERROR: this day has no errrands");
	}
	i = 0;
	J0x36:

	// End:0x9D [Loop If]
	if(__NFUN_150__(i, Errands.Length))
	{
		// End:0x93
		if(__NFUN_129__(Errands[i].CheckForValidErrandGoals()))
		{
			__NFUN_232__("ERROR: this day has errands with missing goals ");
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x36;
	}
	return;
}
