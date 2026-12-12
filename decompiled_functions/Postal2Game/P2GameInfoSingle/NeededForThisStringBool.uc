Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.NeededForThisStringBool'
function NeededForThisStringBool()
{
	local @NULL CheckA;

	GroupString = __NFUN_235__(string(CheckA.Group));
	i = __NFUN_126__(GroupString, StrTrue);
	// End:0x4C
	if(__NFUN_130__(__NFUN_153__(i, 0), __NFUN_129__(bCheck)))
	{
		Needed = 0;
		return;
	}
	i = __NFUN_126__(GroupString, StrFalse);
	// End:0x7E
	if(__NFUN_130__(__NFUN_153__(i, 0), bCheck))
	{
		Needed = 0;
		return;
	}
	Needed = 1;
	return;
}
