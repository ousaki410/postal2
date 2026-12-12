Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.CheckForFire'
function CheckForFire()
{
	local @NULL startpt;

	// End:0x2C
	foreach __NFUN_309__(Class'BaseFX.FireEmitter', HitActor, HitLocation, HitNormal, endpt, startpt)
	{		
		return HitActor;		
	}	
	return none;
	return;
}
