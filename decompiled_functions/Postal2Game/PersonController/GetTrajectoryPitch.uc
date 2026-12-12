Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.GetTrajectoryPitch'
function GetTrajectoryPitch()
{
	local float dx;

	G = __NFUN_186__(Gravity);
	// End:0x70
	if(bCalcLowerTrajectory)
	{
		radian = __NFUN_190__(__NFUN_172__(__NFUN_175__(__NFUN_194__(projSpeed), __NFUN_193__(__NFUN_175__(__NFUN_194__(__NFUN_194__(projSpeed)), __NFUN_171__(G, __NFUN_174__(__NFUN_171__(G, __NFUN_194__(dx)), __NFUN_171__(__NFUN_171__(float(2), dy), __NFUN_194__(projSpeed))))))), __NFUN_171__(G, dx)));		
	}
	else
	{
		radian = __NFUN_190__(__NFUN_172__(__NFUN_174__(__NFUN_194__(projSpeed), __NFUN_193__(__NFUN_175__(__NFUN_194__(__NFUN_194__(projSpeed)), __NFUN_171__(G, __NFUN_174__(__NFUN_171__(G, __NFUN_194__(dx)), __NFUN_171__(__NFUN_171__(float(2), dy), __NFUN_194__(projSpeed))))))), __NFUN_171__(G, dx)));
	}
	ratio = __NFUN_172__(radian, 1.5707964);
	return int(__NFUN_171__(ratio, 16384.0000000));
	return;
}
