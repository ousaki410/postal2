Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.GameState.GetTimeElapsed'
function GetTimeElapsed()
{
	local float ReturnValue;

	// End:0x138
	if(__NFUN_119__(P2GameInfoSingle(Level.Game), none))
	{
		// End:0x132
		if(P2GameInfoSingle(Level.Game).bStrictTime)
		{
			// End:0x68
			if(__NFUN_217__(TimeStop, vect(0.0000000, 0.0000000, 0.0000000)))
			{
				TimeNow = Level.GetMillisecondsNow();				
			}
			else
			{
				TimeNow = TimeStop;
			}
			DaysElapsed = __NFUN_175__(TimeNow.X, TimeStart.X);
			SecsElapsed = __NFUN_175__(TimeNow.Y, TimeStart.Y);
			MsElapsed = __NFUN_175__(TimeNow.Z, TimeStart.Z);
			// End:0xF6
			if(__NFUN_130__(__NFUN_179__(DaysElapsed, float(4)), __NFUN_179__(SecsElapsed, float(10800))))
			{
				ActualTimeElapsed = 360000.0000000;				
			}
			else
			{
				ActualTimeElapsed = __NFUN_171__(DaysElapsed, float(86400));
				__NFUN_184__(ActualTimeElapsed, SecsElapsed);
				__NFUN_184__(ActualTimeElapsed, __NFUN_172__(MsElapsed, 1000.0000000));
			}
			return ActualTimeElapsed;			
		}
		else
		{
			return TimeElapsed;
		}
	}
	return;
}
