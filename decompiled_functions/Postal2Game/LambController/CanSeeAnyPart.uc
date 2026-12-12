Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.CanSeeAnyPart'
function CanSeeAnyPart()
{
	local @NULL Looker;

	// End:0x24
	if(__NFUN_548__(Other.Location, Looker.Location))
	{
		return true;
	}
	userad = __NFUN_171__(0.6000000, Other.CollisionRadius);
	startdir = __NFUN_226__(__NFUN_216__(Other.Location, Looker.Location));
	checkdir.X = __NFUN_169__(startdir.Y);
	checkdir.Y = startdir.X;
	checkdir.Z = startdir.Z;
	checkdir = __NFUN_213__(userad, checkdir);
	StartP = __NFUN_215__(Looker.Location, checkdir);
	endp = __NFUN_215__(Other.Location, checkdir);
	// End:0x100
	if(__NFUN_548__(endp, StartP))
	{
		return true;
	}
	checkdir.X = startdir.Y;
	checkdir.Y = __NFUN_169__(startdir.X);
	checkdir.Z = startdir.Z;
	checkdir = __NFUN_213__(userad, checkdir);
	StartP = __NFUN_215__(Looker.Location, checkdir);
	endp = __NFUN_215__(Other.Location, checkdir);
	// End:0x19B
	if(__NFUN_548__(endp, StartP))
	{
		return true;
	}
	return false;
	return;
}
