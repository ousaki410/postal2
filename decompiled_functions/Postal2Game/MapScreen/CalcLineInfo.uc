Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.CalcLineInfo'
function CalcLineInfo()
{
	local float X1;

	dx = __NFUN_175__(X2, X1);
	dy = __NFUN_175__(Y2, Y1);
	Length = __NFUN_193__(__NFUN_174__(__NFUN_171__(dx, dx), __NFUN_171__(dy, dy)));
	angle = __NFUN_171__(Acos(__NFUN_172__(dx, Length)), 57.2957687);
	// End:0x84
	if(__NFUN_176__(dy, float(0)))
	{
		angle = __NFUN_175__(360.0000000, angle);
	}
	return;
}
