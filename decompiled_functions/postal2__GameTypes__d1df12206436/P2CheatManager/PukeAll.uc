Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.PukeAll'
exec function PukeAll()
{
	local @NULL CheckP;

	// End:0x17
	if(__NFUN_129__(RecordCheater("PukeAll", true)))
	{
		return;
	}
	// End:0x79
	foreach Outer.__NFUN_313__(Class'BasePeople.PersonPawn', CheckP)
	{
		// End:0x78
		if(__NFUN_130__(__NFUN_129__(CheckP.bSliderStasis), __NFUN_119__(CheckP.myHead, none)))
		{
			Head(CheckP.myHead).StartPuking(1);
		}		
	}	
	return;
}
