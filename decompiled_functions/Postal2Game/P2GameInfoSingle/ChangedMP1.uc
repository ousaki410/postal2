Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.ChangedMP1'
function ChangedMP1()
{
	local bool ReturnValue;

	oldval = int(ConsoleCommand(__NFUN_168__("get ", "Postal2Game.P2GameInfoSingle MultCast")));
	return __NFUN_130__(__NFUN_130__(__NFUN_150__(oldval, 5), __NFUN_151__(MultCast, 5)), __NFUN_152__(MultCast, __NFUN_144__(2, 5)));
	return;
}
