Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.HasStraightPath'
function HasStraightPath()
{
	local @NULL HerePoint;

	// End:0x14
	if(__NFUN_129__(__NFUN_548__(DestPoint, HerePoint)))
	{
		return false;
	}
	startdir = __NFUN_226__(__NFUN_216__(DestPoint, HerePoint));
	checkdir.X = __NFUN_169__(startdir.Y);
	checkdir.Y = startdir.X;
	checkdir.Z = startdir.Z;
	checkdir = __NFUN_213__(userad, checkdir);
	StartP = __NFUN_215__(HerePoint, checkdir);
	endp = __NFUN_215__(DestPoint, checkdir);
	// End:0xB3
	if(__NFUN_129__(__NFUN_548__(endp, StartP)))
	{
		return false;
	}
	st1 = StartP;
	end1 = endp;
	checkdir.X = startdir.Y;
	checkdir.Y = __NFUN_169__(startdir.X);
	checkdir.Z = startdir.Z;
	checkdir = __NFUN_213__(userad, checkdir);
	StartP = __NFUN_215__(HerePoint, checkdir);
	endp = __NFUN_215__(DestPoint, checkdir);
	// End:0x154
	if(__NFUN_129__(__NFUN_548__(endp, StartP)))
	{
		return false;
	}
	return true;
	return;
}
