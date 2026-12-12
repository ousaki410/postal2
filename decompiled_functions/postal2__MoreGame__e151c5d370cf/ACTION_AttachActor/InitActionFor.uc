Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ACTION_AttachActor.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	// End:0x22
	foreach C.__NFUN_304__(Class'Engine.Actor', RiderActor, RiderTag)
	{
		// End:0x22
		break;		
	}	
	// End:0x45
	foreach C.__NFUN_304__(Class'Engine.Actor', TargetActor, TargetTag)
	{
		// End:0x45
		break;		
	}	
	// End:0x99
	if(__NFUN_114__(RiderActor, none))
	{
		__NFUN_232__(__NFUN_168__(string(self), "could not find a rider! ===================================="));		
	}
	else
	{
		// End:0xEC
		if(__NFUN_114__(TargetActor, none))
		{
			__NFUN_232__(__NFUN_168__(string(self), "could not find a target! ==================================="));			
		}
		else
		{
			// End:0x143
			if(__NFUN_254__(TargetBone, 'None'))
			{
				__NFUN_232__(__NFUN_168__(string(self), "no bone defined for attachment! ============================"));				
			}
			else
			{
				// End:0x1BC
				if(__NFUN_129__(TargetActor.AttachToBone(RiderActor, TargetBone)))
				{
					__NFUN_232__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(self), "failed to attach"), string(RiderActor)), "to"), string(TargetActor)), "at"), string(TargetBone)), "! =================="));					
				}
				else
				{
					RiderActor.SetRelativeLocation(RelativeLocation);
					RiderActor.SetRelativeRotation(RelativeRotation);
				}
			}
		}
	}
	return false;
	return;
}
