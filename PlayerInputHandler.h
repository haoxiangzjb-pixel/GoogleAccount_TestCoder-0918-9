#pragma once

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "PlayerInputHandler.generated.h"

/**
 * APlayerInputHandler class handles player input in Unreal Engine
 */
UCLASS()
class APlayerInputHandler : public APlayerController
{
    GENERATED_BODY()

public:
    APlayerInputHandler();

    // Called when the game starts or when spawned
    virtual void BeginPlay() override;

    // Called every frame
    virtual void Tick(float DeltaTime) override;

    // Called to bind functionality to input
    virtual void SetupInputComponent() override;

protected:
    // Movement functions
    void MoveForward(float Value);
    void MoveRight(float Value);

    // Action functions
    void Jump();
    void StopJump();
    void LookUp(float Value);
    void Turn(float Value);

private:
    // Input mapping context reference
    class UInputMappingContext* InputMappingContext;

    // Input action references
    class UInputAction* MoveForwardAction;
    class UInputAction* MoveRightAction;
    class UInputAction* JumpAction;
    class UInputAction* LookUpAction;
    class UInputAction* TurnAction;
};