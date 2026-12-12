Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.DayBase.DeActivateErrand'
function DeActivateErrand()
{
	local int Errand;

	// End:0x4C
	if(Errands[Errand].IsActive())
	{
		Errands[Errand].DeActivate();
		// End:0x45
		if(__NFUN_154__(ActiveErrands, -1))
		{
			NumActiveErrands();			
		}
		else
		{
			__NFUN_166__(ActiveErrands);
		}
	}
	return;
}
