Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.ChameleonPlus.RandomizeScale'
function RandomizeScale()
{
	local float DScale;

	DScale = __NFUN_174__(DScale, __NFUN_172__(__NFUN_175__(MyRand(), 0.5000000), float(1)));
	return;
}
