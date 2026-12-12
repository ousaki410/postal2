Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.QPoint.PrepForEntry'
function PrepForEntry()
{
	local @NULL lambc;

	lastpoint = GetEndEntryPoint(lambc, Other);
	lambc.SetLastInLine(Pawn(LastInLine));
	// End:0x5F
	if(__NFUN_119__(EndMarker, none))
	{
		lambc.SetEndPoint(lastpoint, EndMarker.CollisionRadius);		
	}
	else
	{
		lambc.SetEndPoint(Location, CollisionRadius);
	}
	// End:0x9D
	if(lambc.__NFUN_281__('LegMotionToTarget'))
	{
		lambc.bPreserveMotionValues = true;
	}
	lambc.SetNextState('EnterQPoint');
	return;
}
