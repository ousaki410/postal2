Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.QPoint.Init.BeginState'
function BeginState()
{
	local @NULL CheckA;

	super.BeginState();
	UseTagToNearestActor(EndTag, CheckA, 1.0000000, false);
	EndMarker = QPathPoint(CheckA);
	// End:0x88
	if(__NFUN_130__(__NFUN_114__(EndMarker, none), __NFUN_132__(__NFUN_255__(EndTag, 'None'), __NFUN_255__(EndTag, 'None'))))
	{
		__NFUN_231__(__NFUN_112__(string(self), " ERROR: End Tag must be a q path point"));
	}
	StartLoc = Location;
	// End:0xB5
	if(__NFUN_119__(EndMarker, none))
	{
		EndLoc = EndMarker.Location;		
	}
	else
	{
		EndLoc = Location;
	}
	LineDirection = __NFUN_226__(__NFUN_216__(EndLoc, StartLoc));
	return;
}
