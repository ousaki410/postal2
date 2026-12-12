Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.PlayerDriving.PlayerMove'
function PlayerMove()
{
	local float DeltaTime;

	DrivenVehicle = KVehicle(Pawn);
	// End:0x45
	if(__NFUN_114__(DrivenVehicle, none))
	{
		__NFUN_231__("PlayerDriving.PlayerMove: No Vehicle");
		return;
	}
	// End:0x57
	if(bPressedJump)
	{
		__NFUN_113__('PlayerWalking');
		return;
	}
	// End:0x7B
	if(__NFUN_177__(aForward, float(1)))
	{
		DrivenVehicle.Throttle = 1.0000000;		
	}
	else
	{
		// End:0xA3
		if(__NFUN_176__(aForward, float(-1)))
		{
			DrivenVehicle.Throttle = -1.0000000;			
		}
		else
		{
			DrivenVehicle.Throttle = 0.0000000;
		}
	}
	// End:0x1DA
	if(DrivenVehicle.bLookSteer)
	{
		__NFUN_229__(DrivenVehicle.Rotation, Right, Forward, Up);
		LookDir = __NFUN_213__(float(-1), Vector(Rotation));
		UpComp = __NFUN_219__(LookDir, Up);
		// End:0x138
		if(__NFUN_177__(__NFUN_186__(UpComp), 0.9800000))
		{
			DrivenVehicle.Steering = 0.0000000;			
		}
		else
		{
			LookDirInPlane = __NFUN_226__(__NFUN_216__(LookDir, __NFUN_212__(Up, UpComp)));
			DesYaw = __NFUN_171__(__NFUN_172__(-65535.0000000, 6.2831998), Acos(__NFUN_246__(__NFUN_219__(LookDirInPlane, Forward), -1.0000000, 1.0000000)));
			// End:0x1A7
			if(__NFUN_177__(__NFUN_219__(LookDirInPlane, Right), float(0)))
			{
				__NFUN_182__(DesYaw, float(-1));
			}
			DrivenVehicle.Steering = __NFUN_246__(__NFUN_171__(DesYaw, DrivenVehicle.LookSteerSens), -1.0000000, 1.0000000);
		}		
	}
	else
	{
		// End:0x202
		if(__NFUN_176__(aStrafe, float(-1)))
		{
			DrivenVehicle.Steering = 1.0000000;			
		}
		else
		{
			// End:0x226
			if(__NFUN_177__(aStrafe, float(1)))
			{
				DrivenVehicle.Steering = -1.0000000;				
			}
			else
			{
				DrivenVehicle.Steering = 0.0000000;
			}
		}
	}
	UpdateRotation(DeltaTime, 2.0000000);
	return;
}
