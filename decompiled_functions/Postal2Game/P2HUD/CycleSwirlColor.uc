Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.CycleSwirlColor'
function CycleSwirlColor()
{
	local float usec;

	// End:0xA1
	if(__NFUN_181__(usespeed, 0.0000000))
	{
		__NFUN_184__(usec, __NFUN_171__(usespeed, DeltaTime));
		// End:0x63
		if(__NFUN_130__(__NFUN_177__(usec, Max), __NFUN_177__(usespeed, float(0))))
		{
			hitmax = 1;
			usec = Max;
			usespeed = __NFUN_169__(usespeed);			
		}
		else
		{
			// End:0xA1
			if(__NFUN_130__(__NFUN_176__(usec, Min), __NFUN_176__(usespeed, float(0))))
			{
				hitmin = 1;
				usec = Min;
				usespeed = __NFUN_169__(usespeed);
			}
		}
	}
	return;
}
