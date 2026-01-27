// PlayerInputHandler.cpp : Defines the player input handler class for Unreal Engine

#include "PlayerInputHandler.h"
#include "GameFramework/InputSettings.h"
#include "Engine/GameInstance.h"

// Sets default values
APlayerInputHandler::APlayerInputHandler()
{
    // Set this actor to call Tick() every frame. You can turn this off to improve performance if you don't need it.
    PrimaryActorTick.bCanEverTick = true;

    // Initialize variables
    bIsMoving = false;
    MoveDirection = FVector::ZeroVector;
    LookRotation = FRotator::ZeroRotator;
}

// Called when the game starts or when spawned
void APlayerInputHandler::BeginPlay()
{
    Super::BeginPlay();
    
    // Get the player controller
    PlayerController = Cast<APlayerController>(GetController());
    
    if (PlayerController)
    {
        // Get the input settings asset
        const UInputSettings* InputSettings = UInputSettings::GetInputSettings();
        
        if (InputSettings)
        {
            // Check for existing action mappings
            TArray<FName> ActionNames;
            InputSettings->GetActionMappingNames(ActionNames);
            
            UE_LOG(LogTemp, Log, TEXT("Found %d action mappings"), ActionNames.Num());
            
            // Check for axis mappings
            TArray<FName> AxisNames;
            InputSettings->GetAxisMappingNames(AxisNames);
            
            UE_LOG(LogTemp, Log, TEXT("Found %d axis mappings"), AxisNames.Num());
        }
    }
}

// Called every frame
void APlayerInputHandler::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);

    // Process movement input
    ProcessMovementInput();
    
    // Process look input
    ProcessLookInput();
}

// Movement input processing
void APlayerInputHandler::ProcessMovementInput()
{
    if (!PlayerController) return;

    float ForwardValue = 0.0f;
    float RightValue = 0.0f;

    // Get movement inputs from axis mappings
    PlayerController->GetInputMouseDelta(ForwardValue, RightValue);
    
    // Alternative: Use GetAxisValue with specific axis names
    // ForwardValue = PlayerController->GetInputAxisValue(TEXT("MoveForward"));
    // RightValue = PlayerController->GetInputAxisValue(TEXT("MoveRight"));

    // Calculate movement direction
    MoveDirection.X = RightValue;
    MoveDirection.Y = ForwardValue;
    MoveDirection.Z = 0.0f;

    // Normalize if magnitude > 1
    if (MoveDirection.SizeSquared() > 1.0f)
    {
        MoveDirection.Normalize();
    }

    // Update movement state
    bIsMoving = !MoveDirection.IsNearlyZero();
}

// Look input processing
void APlayerInputHandler::ProcessLookInput()
{
    if (!PlayerController) return;

    float LookUpValue = 0.0f;
    float LookYawValue = 0.0f;

    // Get mouse look inputs
    PlayerController->GetInputMouseDelta(LookUpValue, LookYawValue);

    // Apply look sensitivity
    LookUpValue *= LookSensitivity;
    LookYawValue *= LookSensitivity;

    // Update rotation
    LookRotation.Pitch += LookUpValue;
    LookRotation.Yaw += LookYawValue;
    LookRotation.Roll = 0.0f;

    // Clamp pitch to avoid over-rotation
    LookRotation.Pitch = FMath::ClampAngle(LookRotation.Pitch, -89.0f, 89.0f);
}

// Jump input detection
bool APlayerInputHandler::IsJumping() const
{
    if (!PlayerController) return false;
    return PlayerController->WasInputKeyJustPressed(EKeys::SpaceBar);
}

// Fire input detection
bool APlayerInputHandler::IsFiring() const
{
    if (!PlayerController) return false;
    return PlayerController->WasInputKeyJustPressed(EKeys::LeftMouseButton);
}

// Sprint input detection
bool APlayerInputHandler::IsSprinting() const
{
    if (!PlayerController) return false;
    return PlayerController->IsInputKeyDown(EKeys::LeftShift);
}

// Getters
FVector APlayerInputHandler::GetMoveDirection() const
{
    return MoveDirection;
}

FRotator APlayerInputHandler::GetLookRotation() const
{
    return LookRotation;
}

bool APlayerInputHandler::GetIsMoving() const
{
    return bIsMoving;
}

float APlayerInputHandler::GetMoveMagnitude() const
{
    return MoveDirection.Size();
}