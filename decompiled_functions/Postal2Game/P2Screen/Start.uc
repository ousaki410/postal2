Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Screen.Start'
function Start()
{
	MaybeLog("P2Screen.Start()");
	bIsRunning = true;
	bEndNow = false;
	bPlayerWantsToEnd = false;
	bTraveling = false;
	bEnableRender = true;
	bTravelRenderMode = false;
	p2p = GetGameSingle();
	bStretch = p2p.GetWidescreenStretch();
	SongHandle = 0;
	ViewportOwner.Actor.bWantsToSkip = 0;
	bShowMsg = false;
	// End:0xCC
	if(__NFUN_130__(__NFUN_114__(BackgroundTex, none), __NFUN_255__(BackgroundName, 'None')))
	{
		BackgroundTex = Texture(DynamicLoadObject(string(BackgroundName), Class'Engine.Texture'));
	}
	// End:0x105
	if(__NFUN_130__(__NFUN_114__(TileTex, none), __NFUN_255__(TileName, 'None')))
	{
		TileTex = Texture(DynamicLoadObject(string(TileName), Class'Engine.Texture'));
	}
	// End:0x145
	if(__NFUN_114__(MyFont, none))
	{
		MyFont = FontInfo(ViewportOwner.Actor.__NFUN_278__(Class<Actor>(DynamicLoadObject(FontInfoClass, Class'Core.Class'))));
	}
	__NFUN_113__('Startup');
	return;
}
