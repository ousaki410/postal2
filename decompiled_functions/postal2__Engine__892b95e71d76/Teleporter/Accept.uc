Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Teleporter.Accept'
simulated function Accept()
{
	local @NULL Incoming;

	__NFUN_118__('Touch');
	newRot = Incoming.Rotation;
	// End:0x93
	if(bChangesYaw)
	{
		OldRot = Incoming.Rotation;
		newRot.Yaw = Rotation.Yaw;
		// End:0x93
		if(__NFUN_119__(Source, none))
		{
			__NFUN_161__(newRot.Yaw, __NFUN_147__(__NFUN_146__(32768, Incoming.Rotation.Yaw), Source.Rotation.Yaw));
		}
	}
	// End:0x22C
	if(__NFUN_119__(Pawn(Incoming), none))
	{
		// End:0x112
		if(__NFUN_154__(int(Role), int(ROLE_Authority)))
		{
			P = Level.ControllerList;
			J0xC7:

			// End:0x112 [Loop If]
			if(__NFUN_119__(P, none))
			{
				// End:0xFB
				if(__NFUN_114__(P.Enemy, Incoming))
				{
					P.__NFUN_514__(Incoming);
				}
				P = P.nextController;
				// [Loop Continue]
				goto J0xC7;
			}
		}
		// End:0x154
		if(__NFUN_129__(Pawn(Incoming).__NFUN_267__(Location)))
		{
			__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " Teleport failed for "), string(Incoming)));
		}
		// End:0x1C8
		if(__NFUN_132__(__NFUN_154__(int(Role), int(ROLE_Authority)), __NFUN_177__(__NFUN_175__(Level.TimeSeconds, LastFired), 0.5000000)))
		{
			Pawn(Incoming).__NFUN_299__(newRot);
			Pawn(Incoming).SetViewRotation(newRot);
			LastFired = Level.TimeSeconds;
		}
		// End:0x218
		if(__NFUN_119__(Pawn(Incoming).Controller, none))
		{
			Pawn(Incoming).Controller.MoveTimer = -1.0000000;
			Pawn(Incoming).SetMoveTarget(self);
		}
		Incoming.PlayTeleportEffect(false, true);		
	}
	else
	{
		// End:0x24B
		if(__NFUN_129__(Incoming.__NFUN_267__(Location)))
		{
			__NFUN_117__('Touch');
			return false;
		}
		// End:0x265
		if(bChangesYaw)
		{
			Incoming.__NFUN_299__(newRot);
		}
	}
	__NFUN_117__('Touch');
	// End:0x28C
	if(bChangesVelocity)
	{
		Incoming.Velocity = TargetVelocity;		
	}
	else
	{
		// End:0x326
		if(bChangesYaw)
		{
			// End:0x2BA
			if(__NFUN_154__(int(Incoming.Physics), int(1)))
			{
				OldRot.Pitch = 0;
			}
			oldDir = Vector(OldRot);
			mag = __NFUN_219__(Incoming.Velocity, oldDir);
			Incoming.Velocity = __NFUN_215__(__NFUN_216__(Incoming.Velocity, __NFUN_213__(mag, oldDir)), __NFUN_213__(mag, Vector(Incoming.Rotation)));
		}
		// End:0x349
		if(bReversesX)
		{
			__NFUN_182__(Incoming.Velocity.X, -1.0000000);
		}
		// End:0x36C
		if(bReversesY)
		{
			__NFUN_182__(Incoming.Velocity.Y, -1.0000000);
		}
		// End:0x38F
		if(bReversesZ)
		{
			__NFUN_182__(Incoming.Velocity.Z, -1.0000000);
		}
	}
	return true;
	return;
}
