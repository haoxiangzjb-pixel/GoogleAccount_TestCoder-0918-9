// PlayerInputHandler.cpp - Handles player input in Unreal Engine

#include "PlayerInputHandler_7392.h"
#include "Engine/Engine.h"
#include "GameFramework/PlayerController.h"
#include "GameFramework/Character.h"

// Sets default values
APlayerInputHandler_7392::APlayerInputHandler_7392()
{
	// Set this character to call Tick() every frame
	PrimaryActorTick.bCanEverTick = true;
}

// Called when the game starts or when spawned
void APlayerInputHandler_7392::BeginPlay()
{
	Super::BeginPlay();
	
	// Register input bindings
	SetupPlayerInputComponent();
}

// Called every frame
void APlayerInputHandler_7392::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);
}

// Called to bind functionality to input
void APlayerInputHandler_7392::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
	Super::SetupPlayerInputComponent(PlayerInputComponent);

	// Bind movement input
	check(PlayerInputComponent);
	PlayerInputComponent->BindAxis("MoveForward", this, &APlayerInputHandler_7392::MoveForward);
	PlayerInputComponent->BindAxis("MoveRight", this, &APlayerInputHandler_7392::MoveRight);

	// Bind action input
	PlayerInputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler_7392::Jump);
	PlayerInputComponent->BindAction("Jump", IE_Released, this, &ACharacter::StopJumping);
}

void APlayerInputHandler_7392::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		// Add movement in the forward direction
		AddMovementInput(GetActorForwardVector(), Value);
	}
}

void APlayerInputHandler_7392::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		// Add movement in the right direction
		AddMovementInput(GetActorRightVector(), Value);
	}
}

void APlayerInputHandler_7392::Jump()
{
	// Handle jump input
	bPressedJump = true;
}