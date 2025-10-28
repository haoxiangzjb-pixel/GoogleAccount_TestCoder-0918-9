#include "InputHandler_4827.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"
#include "InputAction.h"
#include "InputMappingContext.h"

AInputHandler_4827::AInputHandler_4827()
{
    // Set this pawn to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
    PrimaryActorTick.bCanEverTick = true;
}

void AInputHandler_4827::BeginPlay()
{
    Super::BeginPlay();

    // Get the Enhanced Input Subsystem
    if (UEnhancedInputLocalPlayerSubsystem* Subsystem = ULocalPlayer::GetSubsystem<UEnhancedInputLocalPlayerSubsystem>(GetLocalPlayer()))
    {
        // Add the input mapping context
        Subsystem->AddMappingContext(InputMappingContext, 0);
    }
}

void AInputHandler_4827::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);
}

void AInputHandler_4827::SetupInputComponent()
{
    Super::SetupInputComponent();

    // Cast the input component to the enhanced input component
    if (UEnhancedInputComponent* EnhancedInputComponent = Cast<UEnhancedInputComponent>(InputComponent))
    {
        // Binding actions
        EnhancedInputComponent->BindAction(MoveForwardAction, ETriggerEvent::Triggered, this, &AInputHandler_4827::MoveForward);
        EnhancedInputComponent->BindAction(MoveRightAction, ETriggerEvent::Triggered, this, &AInputHandler_4827::MoveRight);
        EnhancedInputComponent->BindAction(JumpAction, ETriggerEvent::Started, this, &AInputHandler_4827::Jump);
        EnhancedInputComponent->BindAction(JumpAction, ETriggerEvent::Completed, this, &AInputHandler_4827::StopJump);
        EnhancedInputComponent->BindAction(LookUpAction, ETriggerEvent::Triggered, this, &AInputHandler_4827::LookUp);
        EnhancedInputComponent->BindAction(TurnAction, ETriggerEvent::Triggered, this, &AInputHandler_4827::Turn);
    }
}

void AInputHandler_4827::MoveForward(float Value)
{
    // Forward/Backward movement
    if (Value != 0.0f)
    {
        AddMovementInput(GetActorForwardVector(), Value);
    }
}

void AInputHandler_4827::MoveRight(float Value)
{
    // Right/Left movement
    if (Value != 0.0f)
    {
        AddMovementInput(GetActorRightVector(), Value);
    }
}

void AInputHandler_4827::Jump()
{
    // Handle jump start
    APlayerController* PC = Cast<APlayerController>(GetController());
    if (PC)
    {
        PC->Jump();
    }
}

void AInputHandler_4827::StopJump()
{
    // Handle jump stop
    APlayerController* PC = Cast<APlayerController>(GetController());
    if (PC)
    {
        PC->StopJumping();
    }
}

void AInputHandler_4827::LookUp(float Value)
{
    // Handle look up/down
    AddControllerPitchInput(Value);
}

void AInputHandler_4827::Turn(float Value)
{
    // Handle turn left/right
    AddControllerYawInput(Value);
}