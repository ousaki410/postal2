Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:570 Names Offset:64 Exports Count:242 Exports Offset:81079 Imports Count:412 Imports Offset:77399
GUID:082F2B314BF23459F6B366A67DFE0B03
Generations Count:1
Performing command: 'obj decompile MultiStuff.MpGary.AcceptHit'
function AcceptHit()
{
	local @NULL HitLocation;

	Momentum = __NFUN_226__(Momentum);
	PercentOfBody = __NFUN_172__(__NFUN_175__(HitLocation.Z, Location.Z), CollisionHeight);
	// End:0x59
	if(__NFUN_176__(Momentum.Z, float(0)))
	{
		__NFUN_184__(PercentOfBody, __NFUN_172__(Momentum.Z, float(2)));
	}
	// End:0x6D
	if(__NFUN_179__(PercentOfBody, 0.3500000))
	{
		return false;		
	}
	else
	{
		return true;
	}
	return;
}
