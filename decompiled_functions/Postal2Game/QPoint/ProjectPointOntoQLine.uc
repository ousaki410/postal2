Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.QPoint.ProjectPointOntoQLine'
function ProjectPointOntoQLine()
{
	local @NULL PPoint;

	v1 = __NFUN_216__(PPoint, StartLoc);
	v2 = __NFUN_216__(PPoint, EndLoc);
	usedir = LineDirection;
	dotcheck1 = __NFUN_219__(usedir, v1);
	dotcheck2 = __NFUN_219__(usedir, v2);
	// End:0x96
	if(__NFUN_132__(__NFUN_177__(dotcheck2, float(0)), __NFUN_176__(dotcheck1, float(0))))
	{
		// End:0x90
		if(__NFUN_130__(__NFUN_151__(CurrentUserNum, 0), __NFUN_129__(bActive)))
		{
			return EndLoc;			
		}
		else
		{
			return StartLoc;
		}
	}
	keeppoint = __NFUN_215__(__NFUN_212__(usedir, dotcheck1), StartLoc);
	return keeppoint;
	return;
}
