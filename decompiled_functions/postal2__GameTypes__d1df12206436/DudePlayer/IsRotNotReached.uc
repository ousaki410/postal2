Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.IsRotNotReached'
simulated function IsRotNotReached()
{
	local @NULL Rot1;

	rRotDiff = Normalize(__NFUN_317__(Normalize(Rot1), Normalize(Rot2)));
	fRotDiff = __NFUN_245__(__NFUN_172__(__NFUN_174__(__NFUN_174__(__NFUN_186__(float(rRotDiff.Yaw)), __NFUN_186__(float(rRotDiff.Roll))), __NFUN_186__(float(rRotDiff.Pitch))), float(3)), 4.0000000);
	return __NFUN_177__(fRotDiff, float(4));
	return;
}
