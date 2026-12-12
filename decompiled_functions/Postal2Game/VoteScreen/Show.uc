Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.VoteScreen.Show'
function Show()
{
	PunchCount = -1;
	bButtonPressed = false;
	bPunchedBallot = false;
	bAllowNextPunch = false;
	bWantInputEvents = true;
	UWindowRootWindow(Master.BaseMenu).bAllowJoyMouse = true;
	ViewportOwner.Actor.ConsoleCommand("HIDEMOUSE");
	// End:0xA7
	if(__NFUN_130__(__NFUN_114__(PunchSound, none), __NFUN_255__(PunchSoundName, 'None')))
	{
		PunchSound = Sound(DynamicLoadObject(string(PunchSoundName), Class'Engine.Sound'));
	}
	// End:0xE0
	if(__NFUN_130__(__NFUN_114__(Cursor, none), __NFUN_255__(CursorName, 'None')))
	{
		Cursor = Texture(DynamicLoadObject(string(CursorName), Class'Engine.Texture'));
	}
	AfterFadeInScreen = 'WaitForPunch';
	Start();
	return;
}
