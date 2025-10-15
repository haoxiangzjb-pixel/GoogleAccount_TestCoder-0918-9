// Fill out your copyright notice in the Description page of Project Settings.

#include "MyCharacter.h"

// Sets default values
AMyCharacter::AMyCharacter()
{
 	// Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;
}

// Called when the game starts or when spawned
void AMyCharacter::BeginPlay()
{
	Super::BeginPlay();
}

// Called every frame
void AMyCharacter::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

	// Use the axis values here to implement movement or rotation logic
	// FVector MovementVector = FVector(MoveForwardAxisValue, MoveRightAxisValue, 0.0f);
	// AddMovementInput(MovementVector, DeltaTime);
	// AddControllerYawInput(TurnAxisValue * DeltaTime);
	// AddControllerPitchInput(LookUpAxisValue * DeltaTime);
}

// Called to bind functionality to input
void AMyCharacter::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
	Super::SetupPlayerInputComponent(PlayerInputComponent);

	// Bind axis mappings
	PlayerInputComponent->BindAxis("MoveForward", this, &AMyCharacter::MoveForward);
	PlayerInputComponent->BindAxis("MoveRight", this, &AMyCharacter::MoveRight);
	PlayerInputComponent->BindAxis("LookUp", this, &AMyCharacter::LookUp);
	PlayerInputComponent->BindAxis("Turn", this, &AMyCharacter::Turn);
}

void AMyCharacter::MoveForward(float Value)
{
	MoveForwardAxisValue = Value;
	// Example: Add movement input along the character's forward vector
	// AddMovementInput(GetActorForwardVector(), Value);
}

void AMyCharacter::MoveRight(float Value)
{
	MoveRightAxisValue = Value;
	// Example: Add movement input along the character's right vector
	// AddMovementInput(GetActorRightVector(), Value);
}

void AMyCharacter::LookUp(float Value)
{
	LookUpAxisValue = Value;
	// Example: Add pitch input to the controller
	// AddControllerPitchInput(Value);
}

void AMyCharacter::Turn(float Value)
{
	TurnAxisValue = Value;
	// Example: Add yaw input to the controller
	// AddControllerYawInput(Value);
}