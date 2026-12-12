Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2InventorySelector.GetColorAsString'
function GetColorAsString()
{
	local @NULL TheColor;

	tempcolor = TheColor;
	R = int(tempcolor.R);
	G = int(tempcolor.G);
	B = int(tempcolor.B);
	A = int(tempcolor.A);
	TheColorStr = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("(R=", string(R)), ",G="), string(G)), ",B="), string(B)), ",A="), string(A)), ")");
	__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " GetColorAsString = "), TheColorStr));
	return TheColorStr;
	return;
}
