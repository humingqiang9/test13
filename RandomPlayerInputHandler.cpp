#include "MyPlayerController.h"
#include "Engine/World.h"

void AMyPlayerController::BeginPlay()
{
	Super::BeginPlay();
}

void AMyPlayerController::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);
}

void AMyPlayerController::SetupInputComponent()
{
	Super::SetupInputComponent();

	// Bind the input axis and actions defined in Project Settings
	if (UInputComponent* PlayerInputComponent = Cast<UInputComponent>(InputComponent))
	{
		// Bind axis mappings
		PlayerInputComponent->BindAxis("MoveForward", this, &AMyPlayerController::MoveForward);
		PlayerInputComponent->BindAxis("MoveRight", this, &AMyPlayerController::MoveRight);

		// Bind action mappings
		PlayerInputComponent->BindAction("Jump", IE_Pressed, this, &AMyPlayerController::Jump);
	}
}

void AMyPlayerController::MoveForward(float Value)
{
	// Add movement logic here, e.g., get the controlled pawn and call its movement function
	if (Value != 0.0f)
	{
		// Example: APawn* ControlledPawn = GetPawn();
		// if (ControlledPawn)
		// {
		//     ControlledPawn->AddMovementInput(GetActorForwardVector(), Value);
		// }
	}
}

void AMyPlayerController::MoveRight(float Value)
{
	// Add movement logic here, e.g., get the controlled pawn and call its movement function
	if (Value != 0.0f)
	{
		// Example: APawn* ControlledPawn = GetPawn();
		// if (ControlledPawn)
		// {
		//     ControlledPawn->AddMovementInput(GetActorRightVector(), Value);
		// }
	}
}

void AMyPlayerController::Jump()
{
	// Add jump logic here, e.g., get the controlled pawn and trigger its jump function
	// Example: APawn* ControlledPawn = GetPawn();
	// if (ControlledPawn)
	// {
	//     ControlledPawn->Jump();
	// }
}