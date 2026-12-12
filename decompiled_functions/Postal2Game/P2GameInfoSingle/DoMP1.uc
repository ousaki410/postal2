Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.DoMP1'
function DoMP1()
{
	local bool bNoWrite;

	// End:0x6D
	if(__NFUN_130__(__NFUN_151__(MultCast, 5), __NFUN_152__(MultCast, __NFUN_144__(2, 5))))
	{
		// End:0x68
		if(__NFUN_129__(bNoWrite))
		{
			ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfoSingle MultCast"), string(MultCast)));
		}
		return true;		
	}
	else
	{
		oldval = int(ConsoleCommand(__NFUN_168__("get ", "Postal2Game.P2GameInfoSingle MultCast")));
		// End:0xCD
		if(__NFUN_130__(__NFUN_151__(oldval, 5), __NFUN_152__(oldval, __NFUN_144__(2, 5))))
		{
			return true;			
		}
		else
		{
			return false;
		}
	}
	return;
}
