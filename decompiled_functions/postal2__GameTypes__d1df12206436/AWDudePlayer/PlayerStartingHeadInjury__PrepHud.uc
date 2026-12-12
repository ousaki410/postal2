Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWDudePlayer.PlayerStartingHeadInjury.PrepHud'
function PrepHud()
{
	local @NULL headstarteffects;

	// End:0x3E
	if(__NFUN_119__(HeadStartClass, none))
	{
		headstarteffects = __NFUN_278__(HeadStartClass, MyPawn,, MyPawn.Location);
		headstarteffects.__NFUN_298__(MyPawn);
	}
	P2HUD(myHUD).StartHeadInjury();
	return;
}
