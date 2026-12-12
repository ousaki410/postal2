Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Actor.DisplayDebug'
simulated function DisplayDebug()
{
	local @NULL Canvas;

	Canvas.Style = 1;
	Canvas.__NFUN_464__("TEST", XL, YL);
	YPos = __NFUN_174__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	Canvas.SetDrawColor(255, 0, 0);
	t = GetDebugName();
	// End:0xAD
	if(bDeleteMe)
	{
		t = __NFUN_112__(t, " DELETED (bDeleteMe == true)");
	}
	Canvas.__NFUN_465__(t, false);
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	Canvas.SetDrawColor(255, 255, 255);
	// End:0x2F3
	if(__NFUN_155__(int(Level.NetMode), int(NM_Standalone)))
	{
		t = "ROLE ";
		switch(Role)
		{
			// End:0x141
			case ROLE_None:
				t = __NFUN_112__(t, "None");
				// End:0x1CF
				break;
			// End:0x161
			case 1:
				t = __NFUN_112__(t, "DumbProxy");
				// End:0x1CF
				break;
			// End:0x186
			case 2:
				t = __NFUN_112__(t, "SimulatedProxy");
				// End:0x1CF
				break;
			// End:0x1AC
			case 3:
				t = __NFUN_112__(t, "AutonomousProxy");
				// End:0x1CF
				break;
			// End:0x1CC
			case 4:
				t = __NFUN_112__(t, "Authority");
				// End:0x1CF
				break;
			// End:0xFFFF
			default:
				break;
		}
		t = __NFUN_112__(t, " REMOTE ROLE ");
		switch(RemoteRole)
		{
			// End:0x20D
			case ROLE_None:
				t = __NFUN_112__(t, "None");
				// End:0x29B
				break;
			// End:0x22D
			case 1:
				t = __NFUN_112__(t, "DumbProxy");
				// End:0x29B
				break;
			// End:0x252
			case 2:
				t = __NFUN_112__(t, "SimulatedProxy");
				// End:0x29B
				break;
			// End:0x278
			case 3:
				t = __NFUN_112__(t, "AutonomousProxy");
				// End:0x29B
				break;
			// End:0x298
			case 4:
				t = __NFUN_112__(t, "Authority");
				// End:0x29B
				break;
			// End:0xFFFF
			default:
				break;
		}
		// End:0x2BC
		if(bTearOff)
		{
			t = __NFUN_112__(t, " Tear Off");
		}
		Canvas.__NFUN_465__(t, false);
		__NFUN_184__(YPos, YL);
		Canvas.SetPos(4.0000000, YPos);
	}
	t = "Physics ";
	switch(Physics)
	{
		// End:0x325
		case 0:
			t = __NFUN_112__(t, "None");
			// End:0x47E
			break;
		// End:0x343
		case 1:
			t = __NFUN_112__(t, "Walking");
			// End:0x47E
			break;
		// End:0x361
		case 2:
			t = __NFUN_112__(t, "Falling");
			// End:0x47E
			break;
		// End:0x380
		case 3:
			t = __NFUN_112__(t, "Swimming");
			// End:0x47E
			break;
		// End:0x39D
		case 4:
			t = __NFUN_112__(t, "Flying");
			// End:0x47E
			break;
		// End:0x3BC
		case 5:
			t = __NFUN_112__(t, "Rotating");
			// End:0x47E
			break;
		// End:0x3DD
		case 6:
			t = __NFUN_112__(t, "Projectile");
			// End:0x47E
			break;
		// End:0x401
		case 7:
			t = __NFUN_112__(t, "Interpolating");
			// End:0x47E
			break;
		// End:0x423
		case 8:
			t = __NFUN_112__(t, "MovingBrush");
			// End:0x47E
			break;
		// End:0x440
		case 9:
			t = __NFUN_112__(t, "Spider");
			// End:0x47E
			break;
		// End:0x45E
		case 10:
			t = __NFUN_112__(t, "Trailer");
			// End:0x47E
			break;
		// End:0x47B
		case 11:
			t = __NFUN_112__(t, "Ladder");
			// End:0x47E
			break;
		// End:0xFFFF
		default:
			break;
	}
	t = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(t, " in physicsvolume "), GetItemName(string(PhysicsVolume))), " on base "), GetItemName(string(Base)));
	// End:0x4F0
	if(bBounce)
	{
		t = __NFUN_112__(t, " - will bounce");
	}
	Canvas.__NFUN_465__(t, false);
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	Canvas.__NFUN_465__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Location: ", string(Location)), " Rotation "), string(Rotation)), false);
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	Canvas.__NFUN_465__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Velocity: ", string(Velocity)), " Speed "), string(__NFUN_225__(Velocity))), false);
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	Canvas.__NFUN_465__(__NFUN_112__("Acceleration: ", string(Acceleration)), false);
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	Canvas.DrawColor.B = 0;
	Canvas.__NFUN_465__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Collision Radius ", string(CollisionRadius)), " Height "), string(CollisionHeight)));
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	Canvas.__NFUN_465__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Collides with Actors ", string(bCollideActors)), ", world "), string(bCollideWorld)), ", proj. target "), string(bProjTarget)));
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	Canvas.__NFUN_465__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Blocks Actors ", string(bBlockActors)), ", players "), string(bBlockPlayers)));
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	t = "Touching ";
	// End:0x7CE
	foreach __NFUN_307__(Class'Engine.Actor', A)
	{
		t = __NFUN_112__(__NFUN_112__(t, GetItemName(string(A))), " ");		
	}	
	// End:0x7FC
	if(__NFUN_122__(t, "Touching "))
	{
		t = "Touching nothing";
	}
	Canvas.__NFUN_465__(t, false);
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	Canvas.DrawColor.R = 0;
	t = "Rendered: ";
	switch(Style)
	{
		// End:0x875
		case 0:
			t = t;
			// End:0x910
			break;
		// End:0x892
		case 1:
			t = __NFUN_112__(t, "Normal");
			// End:0x910
			break;
		// End:0x8AF
		case 2:
			t = __NFUN_112__(t, "Masked");
			// End:0x910
			break;
		// End:0x8D1
		case 3:
			t = __NFUN_112__(t, "Translucent");
			// End:0x910
			break;
		// End:0x8F1
		case 4:
			t = __NFUN_112__(t, "Modulated");
			// End:0x910
			break;
		// End:0x90D
		case 5:
			t = __NFUN_112__(t, "Alpha");
			// End:0x910
			break;
		// End:0xFFFF
		default:
			break;
	}
	switch(DrawType)
	{
		// End:0x933
		case 0:
			t = __NFUN_112__(t, " None");
			// End:0xA46
			break;
		// End:0x952
		case 1:
			t = __NFUN_112__(t, " Sprite ");
			// End:0xA46
			break;
		// End:0x96F
		case 2:
			t = __NFUN_112__(t, " Mesh ");
			// End:0xA46
			break;
		// End:0x98D
		case 3:
			t = __NFUN_112__(t, " Brush ");
			// End:0xA46
			break;
		// End:0x9B0
		case 4:
			t = __NFUN_112__(t, " RopeSprite ");
			// End:0xA46
			break;
		// End:0x9D7
		case 5:
			t = __NFUN_112__(t, " VerticalSprite ");
			// End:0xA46
			break;
		// End:0x9F9
		case 6:
			t = __NFUN_112__(t, " Terraform ");
			// End:0xA46
			break;
		// End:0xA20
		case 7:
			t = __NFUN_112__(t, " SpriteAnimOnce ");
			// End:0xA46
			break;
		// End:0xA43
		case 8:
			t = __NFUN_112__(t, " StaticMesh ");
			// End:0xA46
			break;
		// End:0xFFFF
		default:
			break;
	}
	// End:0xBA0
	if(__NFUN_154__(int(DrawType), int(2)))
	{
		t = __NFUN_112__(t, string(Mesh));
		// End:0xAE5
		if(__NFUN_151__(Skins.Length, 0))
		{
			t = __NFUN_112__(t, " skins: ");
			i = 0;
			J0xA94:

			// End:0xAE5 [Loop If]
			if(__NFUN_150__(i, Skins.Length))
			{
				// End:0xABB
				if(__NFUN_114__(Skins[i], none))
				{
					// [Explicit Break]
					goto J0xAE5;
					// [Explicit Continue]
					goto J0xADB;
				}
				t = __NFUN_112__(__NFUN_112__(t, string(Skins[i])), ", ");
				J0xADB:

				__NFUN_165__(i);
				// [Loop Continue]
				goto J0xA94;
			}
		}
		J0xAE5:

		Canvas.__NFUN_465__(t, false);
		__NFUN_184__(YPos, YL);
		Canvas.SetPos(4.0000000, YPos);
		GetAnimParams(0, Anim, frame, Rate);
		t = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("AnimSequence ", string(Anim)), " Frame "), string(frame)), " Rate "), string(Rate));
		// End:0xB9D
		if(bAnimByOwner)
		{
			t = __NFUN_112__(t, " Anim by Owner");
		}		
	}
	else
	{
		// End:0xBD9
		if(__NFUN_132__(__NFUN_154__(int(DrawType), int(1)), __NFUN_154__(int(DrawType), int(7))))
		{
			t = __NFUN_112__(t, string(Texture));			
		}
		else
		{
			// End:0xBFD
			if(__NFUN_154__(int(DrawType), int(3)))
			{
				t = __NFUN_112__(t, string(Brush));
			}
		}
	}
	Canvas.__NFUN_465__(t, false);
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	Canvas.DrawColor.B = 255;
	Canvas.__NFUN_465__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Tag: ", string(Tag)), " Event: "), string(Event)), " STATE: "), string(__NFUN_284__())), false);
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	Canvas.__NFUN_465__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Instigator ", GetItemName(string(Instigator))), " Owner "), GetItemName(string(Owner))));
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	Canvas.__NFUN_465__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Timer: ", string(TimerCounter)), " LifeSpan "), string(LifeSpan)), " AmbientSound "), string(AmbientSound)));
	__NFUN_184__(YPos, YL);
	Canvas.SetPos(4.0000000, YPos);
	return;
}
