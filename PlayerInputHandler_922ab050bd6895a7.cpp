// PlayerInputHandler_922ab050bd6895a7.cpp
// Unreal Engine C++ Player Input Handler Class

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"
#include "InputActionValue.h"
#include "InputMappingContext.h"
#include "PlayerInputHandler_922ab050bd6895a7.h"

// Note: In a real project, you would also have a corresponding .h file:
// PlayerInputHandler_922ab050bd6895a7.h

UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Input")
TObjectPtr<UInputMappingContext> DefaultMappingContext;

UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "Input")
TObjectPtr<UInputAction> MoveAction;

UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "Input")
TObjectPtr<UInputAction> LookAction;

UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "Input")
TObjectPtr<UInputAction> JumpAction;

UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "Input")
TObjectPtr<UInputAction> SprintAction;

UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "Input")
TObjectPtr<UInputAction> InteractAction;

UPROPERTY(EditAnywhere, BlueprintReadOnly, Category = "Input")
TObjectPtr<UInputAction> CrouchAction;

// Movement parameters
UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Movement")
float MovementSpeed = 600.0f;

UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Movement")
float LookSensitivity = 1.0f;

UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Movement")
float SprintMultiplier = 1.5f;

// Internal state
bool bIsSprinting = false;
bool bIsCrouched = false;

void APlayerInputHandler_922ab050bd6895a7::SetupInputComponent()
{
    Super::SetupInputComponent();

    // Get the local player subsystem
    if (APlayerController* PlayerController = Cast<APlayerController>(GetOwner()))
    {
        if (ULocalPlayer* LocalPlayer = PlayerController->GetLocalPlayer())
        {
            if (UEnhancedInputLocalPlayerSubsystem* Subsystem = ULocalPlayer::GetSubsystem<UEnhancedInputLocalPlayerSubsystem>(LocalPlayer))
            {
                // Add the mapping context
                if (DefaultMappingContext)
                {
                    Subsystem->AddMappingContext(DefaultMappingContext, 0);
                }
            }
        }
    }

    UEnhancedInputComponent* EnhancedInput = Cast<UEnhancedInputComponent>(InputComponent);
    if (!EnhancedInput)
    {
        return;
    }

    // Bind actions
    if (MoveAction)
    {
        EnhancedInput->BindAction(MoveAction, ETriggerEvent::Triggered, this, &APlayerInputHandler_922ab050bd6895a7::HandleMove);
    }

    if (LookAction)
    {
        EnhancedInput->BindAction(LookAction, ETriggerEvent::Triggered, this, &APlayerInputHandler_922ab050bd6895a7::HandleLook);
    }

    if (JumpAction)
    {
        EnhancedInput->BindAction(JumpAction, ETriggerEvent::Started, this, &APlayerInputHandler_922ab050bd6895a7::HandleJump);
        EnhancedInput->BindAction(JumpAction, ETriggerEvent::Completed, this, &APlayerInputHandler_922ab050bd6895a7::HandleStopJumping);
    }

    if (SprintAction)
    {
        EnhancedInput->BindAction(SprintAction, ETriggerEvent::Started, this, &APlayerInputHandler_922ab050bd6895a7::HandleSprintStart);
        EnhancedInput->BindAction(SprintAction, ETriggerEvent::Completed, this, &APlayerInputHandler_922ab050bd6895a7::HandleSprintEnd);
    }

    if (InteractAction)
    {
        EnhancedInput->BindAction(InteractAction, ETriggerEvent::Started, this, &APlayerInputHandler_922ab050bd6895a7::HandleInteract);
    }

    if (CrouchAction)
    {
        EnhancedInput->BindAction(CrouchAction, ETriggerEvent::Started, this, &APlayerInputHandler_922ab050bd6895a7::HandleCrouchToggle);
    }
}

void APlayerInputHandler_922ab050bd6895a7::HandleMove(const FInputActionValue& Value)
{
    FVector2D MovementVector = Value.Get<FVector2D>();

    if (Controller != nullptr)
    {
        FRotator Rotation = Controller->GetControlRotation();
        FRotator YawRotation(0, Rotation.Yaw, 0);

        FVector ForwardDirection = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::X);
        FVector RightDirection = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::Y);

        float CurrentSpeed = MovementSpeed;
        if (bIsSprinting)
        {
            CurrentSpeed *= SprintMultiplier;
        }
        if (bIsCrouched)
        {
            CurrentSpeed *= 0.5f;
        }

        AddMovementInput(ForwardDirection, MovementVector.Y * CurrentSpeed);
        AddMovementInput(RightDirection, MovementVector.X * CurrentSpeed);
    }
}

void APlayerInputHandler_922ab050bd6895a7::HandleLook(const FInputActionValue& Value)
{
    FVector2D LookAxisVector = Value.Get<FVector2D>();

    if (Controller != nullptr)
    {
        AddControllerYawInput(LookAxisVector.X * LookSensitivity);
        AddControllerPitchInput(LookAxisVector.Y * LookSensitivity);
    }
}

void APlayerInputHandler_922ab050bd6895a7::HandleJump()
{
    if (!bIsCrouched)
    {
        Jump();
    }
}

void APlayerInputHandler_922ab050bd6895a7::HandleStopJumping()
{
    StopJumping();
}

void APlayerInputHandler_922ab050bd6895a7::HandleSprintStart()
{
    bIsSprinting = true;
}

void APlayerInputHandler_922ab050bd6895a7::HandleSprintEnd()
{
    bIsSprinting = false;
}

void APlayerInputHandler_922ab050bd6895a7::HandleInteract()
{
    // Interaction logic - customize based on your game needs
    UE_LOG(LogTemp, Log, TEXT("Interact action triggered"));
    
    // Example: Perform line trace for interactable objects
    // This is a placeholder for actual interaction implementation
}

void APlayerInputHandler_922ab050bd6895a7::HandleCrouchToggle()
{
    if (bIsCrouched)
    {
        UnCrouch();
        bIsCrouched = false;
    }
    else
    {
        Crouch();
        bIsCrouched = true;
    }
}

// Constructor
APlayerInputHandler_922ab050bd6895a7::APlayerInputHandler_922ab050bd6895a7()
{
    PrimaryActorTick.bCanEverTick = true;
    
    // Enable input
    AutoPossessPlayer = EAutoReceiveInput::Player0;
}

// Tick function
void APlayerInputHandler_922ab050bd6895a7::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);
}

// BeginPlay
void APlayerInputHandler_922ab050bd6895a7::BeginPlay()
{
    Super::BeginPlay();
}
