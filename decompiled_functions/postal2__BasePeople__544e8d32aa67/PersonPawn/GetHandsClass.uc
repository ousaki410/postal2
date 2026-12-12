Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.PersonPawn.GetHandsClass'
function GetHandsClass()
{
	local Class ReturnValue;

	// End:0x95
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(bPlayer, Level.Game.bIsSingleplayer), __NFUN_119__(P2GameInfoSingle(Level.Game), none)), P2GameInfoSingle(Level.Game).VerifySeqTime()), Controller.bIsPlayer))
	{
		UseClass = Class<Weapon>(DynamicLoadObject(HandsClassEnhanced, Class'Core.Class'));		
	}
	else
	{
		UseClass = Class<Weapon>(DynamicLoadObject(HandsClassNormal, Class'Core.Class'));
	}
	return UseClass;
	return;
}
