#include "MyGamePlayerController.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"

AMyGamePlayerController::AMyGamePlayerController()
{
}

void AMyGamePlayerController::SetupInputComponent()
{
	Super::SetupInputComponent();

	// Get the Enhanced Input Component
	if (UEnhancedInputComponent* EnhancedInputComponent = Cast<UEnhancedInputComponent>(InputComponent))
	{
		// Bind actions here if using Enhanced Input
		// Example:
		// EnhancedInputComponent->BindAction(MoveForwardAction, ETriggerEvent::Triggered, this, &AMyGamePlayerController::MoveForward);
		// EnhancedInputComponent->BindAction(MoveRightAction, ETriggerEvent::Triggered, this, &AMyGamePlayerController::MoveRight);
		// EnhancedInputComponent->BindAction(LookUpAction, ETriggerEvent::Triggered, this, &AMyGamePlayerController::LookUp);
		// EnhancedInputComponent->BindAction(TurnAction, ETriggerEvent::Triggered, this, &AMyGamePlayerController::Turn);
	}
	else
	{
		// Fallback for standard input
		InputComponent->BindAxis("MoveForward", this, &AMyGamePlayerController::MoveForward);
		InputComponent->BindAxis("MoveRight", this, &AMyGamePlayerController::MoveRight);
		InputComponent->BindAxis("LookUp", this, &AMyGamePlayerController::LookUp);
		InputComponent->BindAxis("Turn", this, &AMyGamePlayerController::Turn);
	}
}

void AMyGamePlayerController::MoveForward(float Value)
{
	// Add movement logic here
}

void AMyGamePlayerController::MoveRight(float Value)
{
	// Add movement logic here
}

void AMyGamePlayerController::LookUp(float Value)
{
	// Add camera look up logic here
}

void AMyGamePlayerController::Turn(float Value)
{
	// Add camera turn logic here
}