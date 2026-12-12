Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.VoteScreen.GotPunch.BeginState'
function BeginState()
{
	local float Duration;

	GetSoundActor().__NFUN_264__(PunchSound, 1);
	Duration = __NFUN_174__(GetSoundDuration(Punches[PunchCount].Snd), 0.5000000);
	GetSoundActor().__NFUN_264__(Punches[PunchCount].Snd, 5);
	// End:0x7C
	if(__NFUN_150__(PunchCount, __NFUN_147__(Punches.Length, 1)))
	{
		DelayedGotoState(Duration, 'WaitForPunch');		
	}
	else
	{
		UWindowRootWindow(Master.BaseMenu).bAllowJoyMouse = false;
		DelayedGotoState(Duration, 'FadeOutScreen');
	}
	return;
}
