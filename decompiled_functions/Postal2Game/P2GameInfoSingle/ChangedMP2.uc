Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.ChangedMP2'
function ChangedMP2()
{
	local bool ReturnValue;

	oldval = int(ConsoleCommand(__NFUN_168__("get ", "Postal2Game.P2GameInfoSingle FinStop")));
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " cheattest old val, oldval "), string(oldval)), " FinStop "), string(FinStop)));
	return __NFUN_130__(__NFUN_130__(__NFUN_150__(oldval, 23), __NFUN_151__(FinStop, 23)), __NFUN_152__(FinStop, __NFUN_144__(2, 23)));
	return;
}
