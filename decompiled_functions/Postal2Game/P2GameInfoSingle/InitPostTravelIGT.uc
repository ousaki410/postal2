Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.InitPostTravelIGT'
function InitPostTravelIGT()
{
	local @NULL PreTravelTime;

	// End:0x0B
	if(bReadyToDrawTime)
	{
		return;
	}
	PreTravelTime = TheGameState.PreTravelTime;
	// End:0x38
	if(__NFUN_217__(PreTravelTime, vect(0.0000000, 0.0000000, 0.0000000)))
	{
		return;
	}
	PostTravelTime = Level.GetMillisecondsNow();
	TheGameState.PreTravelTime = vect(0.0000000, 0.0000000, 0.0000000);
	// End:0x12B
	if(__NFUN_217__(TheGameState.TimeStop, vect(0.0000000, 0.0000000, 0.0000000)))
	{
		CurrentDays = __NFUN_175__(PostTravelTime.X, PreTravelTime.X);
		CurrentSeconds = __NFUN_175__(PostTravelTime.Y, PreTravelTime.Y);
		CurrentMilliseconds = __NFUN_175__(PostTravelTime.Z, PreTravelTime.Z);
		__NFUN_184__(TheGameState.TimeStart.X, CurrentDays);
		__NFUN_184__(TheGameState.TimeStart.Y, CurrentSeconds);
		__NFUN_184__(TheGameState.TimeStart.Z, CurrentMilliseconds);
	}
	bReadyToDrawTime = true;
	return;
}
