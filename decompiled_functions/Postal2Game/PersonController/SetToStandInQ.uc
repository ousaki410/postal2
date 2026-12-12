Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.SetToStandInQ'
function SetToStandInQ()
{
	local @NULL newq;

	// End:0x48
	if(__NFUN_254__(MyPawn.StartInterest, 'None'))
	{
		PrintStateError(" No StartInterest tag for GoStandInQueue");
	}
	// End:0x80
	foreach __NFUN_313__(Class'Postal2Game.QPoint', newq, MyPawn.StartInterest)
	{
		newq.PrepStartupActorsToUseMe(MyPawn, 0);		
		return;		
	}	
	// End:0xBE
	if(__NFUN_114__(newq, none))
	{
		PrintStateError(__NFUN_112__(" Bad StartInterest tag: ", string(MyPawn.StartInterest)));
	}
	return;
}
