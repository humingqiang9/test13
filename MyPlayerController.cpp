// Copyright Epic Games, Inc. All Rights Reserved.

#include "MyPlayerController.h"
#include "Engine/World.h"

void AMyPlayerController::SetupInputComponent()
{
	Super::SetupInputComponent();

	// Bind input axis
	if (InputComponent)
	{
		InputComponent->BindAxis("MoveForward", this, &AMyPlayerController::MoveForward);
		InputComponent->BindAxis("MoveRight", this, &AMyPlayerController::MoveRight);
		InputComponent->BindAction("Jump", IE_Pressed, this, &AMyPlayerController::Jump);
		InputComponent->BindAction("Jump", IE_Released, this, &AMyPlayerController::StopJump);
	}
}

void AMyPlayerController::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		// Add movement in the forward direction
		AddMovementInput(GetActorForwardVector(), Value);
	}
}

void AMyPlayerController::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		// Add movement in the right direction
		AddMovementInput(GetActorRightVector(), Value);
	}
}

void AMyPlayerController::Jump()
{
	// Handle jump start
	if (CanJump())
	{
		// Example jump logic (specifics depend on your character class)
		// Cast<ACharacter>(GetPawn())->Jump();
	}
}

void AMyPlayerController::StopJump()
{
	// Handle jump stop
	// Cast<ACharacter>(GetPawn())->StopJumping();
}

bool AMyPlayerController::CanJump() const
{
	// Example condition
	return GetPawn() && GetPawn()->IsLocallyControlled();
}