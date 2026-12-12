Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.BaseballBatJingleMaker.SetupFor'
function SetupFor()
{
	local @NULL Other;

	// End:0x3F
	if(__NFUN_119__(Head(Other), none))
	{
		OurHead = Head(Other);
		StartLocation = OurHead.Location;
		bInitialized = true;		
	}
	else
	{
		__NFUN_232__(__NFUN_168__("Can't use actor of class", string(Other.Class)));
		__NFUN_279__();
	}
	// End:0x85
	if(__NFUN_178__(__NFUN_195__(), 0.1000000))
	{
		__NFUN_280__(1.0000000, false);
	}
	return;
}
