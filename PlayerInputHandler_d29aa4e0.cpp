// PlayerInputHandler.cpp
// Unreal Engine C++ class for handling player input

#pragma once

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "PlayerInputHandler.generated.h"

/**
 * UPlayerInputHandler
 * 
 * A Unreal Engine C++ class that handles player input actions and mappings.
 * This class demonstrates enhanced input system integration with UE5's Input Action system.
 */
UCLASS()
class YOURPROJECT_API APlayerInputHandler : public APlayerController
{
    GENERATED_BODY()

public:
    // Constructor
    APlayerInputHandler();

protected:
    // Called when the game starts or when spawned
    virtual void BeginPlay() override;

public:
    // Called every frame
    virtual void Tick(float DeltaTime) override;

    // Setup input component bindings
    virtual void SetupInputComponent() override;

private:
    // Input Action handlers
    UFUNCTION()
    void HandleMoveAction(const FInputActionValue& Value);

    UFUNCTION()
    void HandleLookAction(const FInputActionValue& Value);

    UFUNCTION()
    void HandleJumpAction(const FInputActionValue& Value);

    UFUNCTION()
    void HandleSprintAction(const FInputActionValue& Value);

    UFUNCTION()
    void HandleInteractAction(const FInputActionValue& Value);

    UFUNCTION()
    void HandleCrouchAction(const FInputActionValue& Value);

private:
    // Movement input properties
    UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Input")
    float MoveSpeed;

    UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Input")
    float LookSensitivity;

    UPROPERTY(EditAnywhere, BlueprintReadWrite, Category = "Input")
    float SprintMultiplier;

    // State flags
    bool bIsSprinting;
    bool bIsCrouched;

    // Cached references
    UPROPERTY()
    class UInputMappingContext* DefaultMappingContext;

    UPROPERTY()
    class UInputAction* MoveAction;

    UPROPERTY()
    class UInputAction* LookAction;

    UPROPERTY()
    class UInputAction* JumpAction;

    UPROPERTY()
    class UInputAction* SprintAction;

    UPROPERTY()
    class UInputAction* InteractAction;

    UPROPERTY()
    class UInputAction* CrouchAction;
};

// Inline implementation
inline APlayerInputHandler::APlayerInputHandler()
    : MoveSpeed(600.0f)
    , LookSensitivity(1.0f)
    , SprintMultiplier(1.5f)
    , bIsSprinting(false)
    , bIsCrouched(false)
    , DefaultMappingContext(nullptr)
    , MoveAction(nullptr)
    , LookAction(nullptr)
    , JumpAction(nullptr)
    , SprintAction(nullptr)
    , InteractAction(nullptr)
    , CrouchAction(nullptr)
{
}

inline void APlayerInputHandler::BeginPlay()
{
    Super::BeginPlay();

    // Add default input mapping context if available
    if (UEnhancedInputLocalPlayerSubsystem* Subsystem = ULocalPlayer::GetSubsystem<UEnhancedInputLocalPlayerSubsystem>(GetLocalPlayer()))
    {
        if (DefaultMappingContext)
        {
            Subsystem->AddMappingContext(DefaultMappingContext, 0);
        }
    }
}

inline void APlayerInputHandler::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);
}

inline void APlayerInputHandler::SetupInputComponent()
{
    Super::SetupInputComponent();

    // Cast to Enhanced Input Component
    if (UEnhancedInputComponent* EnhancedInputComponent = Cast<UEnhancedInputComponent>(InputComponent))
    {
        // Bind movement action
        if (MoveAction)
        {
            EnhancedInputComponent->BindAction(MoveAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::HandleMoveAction);
        }

        // Bind look action
        if (LookAction)
        {
            EnhancedInputComponent->BindAction(LookAction, ETriggerEvent::Triggered, this, &APlayerInputHandler::HandleLookAction);
        }

        // Bind jump action
        if (JumpAction)
        {
            EnhancedInputComponent->BindAction(JumpAction, ETriggerEvent::Started, this, &APlayerInputHandler::HandleJumpAction);
        }

        // Bind sprint action
        if (SprintAction)
        {
            EnhancedInputComponent->BindAction(SprintAction, ETriggerEvent::Started, this, &APlayerInputHandler::HandleSprintAction);
            EnhancedInputComponent->BindAction(SprintAction, ETriggerEvent::Completed, this, &APlayerInputHandler::HandleSprintAction);
        }

        // Bind interact action
        if (InteractAction)
        {
            EnhancedInputComponent->BindAction(InteractAction, ETriggerEvent::Started, this, &APlayerInputHandler::HandleInteractAction);
        }

        // Bind crouch action
        if (CrouchAction)
        {
            EnhancedInputComponent->BindAction(CrouchAction, ETriggerEvent::Started, this, &APlayerInputHandler::HandleCrouchAction);
        }
    }
}

inline void APlayerInputHandler::HandleMoveAction(const FInputActionValue& Value)
{
    FVector2D MovementVector = Value.Get<FVector2D>();

    APawn* ControlledPawn = GetPawn();
    if (ControlledPawn)
    {
        FRotator ControlRotation = GetControlRotation();
        FRotator YawRotation(0, ControlRotation.Yaw, 0);

        FVector ForwardDirection = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::X);
        FVector RightDirection = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::Y);

        float CurrentSpeed = bIsSprinting ? MoveSpeed * SprintMultiplier : MoveSpeed;
        
        ControlledPawn->AddMovementInput(ForwardDirection, MovementVector.Y * CurrentSpeed);
        ControlledPawn->AddMovementInput(RightDirection, MovementVector.X * CurrentSpeed);
    }
}

inline void APlayerInputHandler::HandleLookAction(const FInputActionValue& Value)
{
    FVector2D LookAxisVector = Value.Get<FVector2D>();

    AddYawInput(LookAxisVector.X * LookSensitivity);
    AddPitchInput(LookAxisVector.Y * LookSensitivity);
}

inline void APlayerInputHandler::HandleJumpAction(const FInputActionValue& Value)
{
    APawn* ControlledPawn = GetPawn();
    if (ControlledPawn)
    {
        ControlledPawn->Jump();
    }
}

inline void APlayerInputHandler::HandleSprintAction(const FInputActionValue& Value)
{
    bIsSprinting = Value.Get<bool>();
    
    APawn* ControlledPawn = GetPawn();
    if (ControlledPawn)
    {
        ControlledPawn->GetCharacterMovement()->MaxWalkSpeed = bIsSprinting ? MoveSpeed * SprintMultiplier : MoveSpeed;
    }
}

inline void APlayerInputHandler::HandleInteractAction(const FInputActionValue& Value)
{
    // Implement interaction logic here
    // This could include line tracing for interactable objects
    UE_LOG(LogTemp, Log, TEXT("Interact action triggered"));
}

inline void APlayerInputHandler::HandleCrouchAction(const FInputActionValue& Value)
{
    APawn* ControlledPawn = GetPawn();
    if (ControlledPawn)
    {
        bIsCrouched = !bIsCrouched;
        
        if (bIsCrouched)
        {
            ControlledPawn->Crouch();
        }
        else
        {
            ControlledPawn->UnCrouch();
        }
    }
}
