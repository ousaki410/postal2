Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpScoreBoard.PostBeginPlay'
function PostBeginPlay()
{
	super(Actor).PostBeginPlay();
	MyFont = FontInfo(__NFUN_278__(Class<Actor>(DynamicLoadObject(Class'MultiGame.MpHUD'.default.FontInfoClass, Class'Core.Class'))));
	PlayerOwner = PlayerController(Owner);
	InitGRI();
	SetupHints();
	return;
}
