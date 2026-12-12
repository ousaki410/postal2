Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.InterestPoint.SetActive'
function SetActive()
{
	local bool bNewActive;

	// End:0x37
	if(__NFUN_243__(bNewActive, bActive))
	{
		// End:0x26
		if(__NFUN_242__(bNewActive, false))
		{
			__NFUN_262__(false, false, false);			
		}
		else
		{
			__NFUN_262__(true);
		}
		bActive = bNewActive;
	}
	return;
}
