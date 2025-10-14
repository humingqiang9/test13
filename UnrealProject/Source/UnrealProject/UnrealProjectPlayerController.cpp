#include "UnrealProjectPlayerController.h"
#include "Engine/World.h"

AUnrealProjectPlayerController::AUnrealProjectPlayerController()
{
	// Enable ticking for this controller
	PrimaryActorTick.bCanEverTick = true;
}

void AUnrealProjectPlayerController::SetupInputComponent()
{
	Super::SetupInputComponent();

	// Bind input actions
	InputComponent->BindAxis("MoveForward", this, &AUnrealProjectPlayerController::MoveForward);
	InputComponent->BindAxis("MoveRight", this, &AUnrealProjectPlayerController::MoveRight);
	InputComponent->BindAxis("LookUp", this, &AUnrealProjectPlayerController::LookUp);
	InputComponent->BindAxis("Turn", this, &AUnrealProjectPlayerController::Turn);
}

void AUnrealProjectPlayerController::BeginPlay()
{
	Super::BeginPlay();
	// Initialization code can go here
}

void AUnrealProjectPlayerController::MoveForward(float Value)
{
	MoveForwardInput = Value;
	// Add movement logic here
}

void AUnrealProjectPlayerController::MoveRight(float Value)
{
	MoveRightInput = Value;
	// Add movement logic here
}

void AUnrealProjectPlayerController::LookUp(float Value)
{
	// Add look up/down logic here
}

void AUnrealProjectPlayerController::Turn(float Value)
{
	// Add turn logic here
}