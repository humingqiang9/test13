#include "PlayerInputHandler_8937.h"
#include "EnhancedInputComponent.h"
#include "EnhancedInputSubsystems.h"

// Sets default values for this component's properties
UPlayerInputHandler_8937::UPlayerInputHandler_8937()
{
	// Set this component to be initialized when the game starts, and to be ticked every frame.  You can turn these features
	// off to improve performance if you don't need them.
	PrimaryComponentTick.bCanEverTick = true;

	// ...
}


// Called when the game starts
void UPlayerInputHandler_8937::BeginPlay()
{
	Super::BeginPlay();

	// ...
	
}


// Called every frame
void UPlayerInputHandler_8937::TickComponent(float DeltaTime, ELevelTick TickType, FActorComponentTickFunction* ThisTickFunction)
{
	Super::TickComponent(DeltaTime, TickType, ThisTickFunction);

	// ...
}

void UPlayerInputHandler_8937::SetupInputComponent(UEnhancedInputComponent* PlayerInputComponent, UInputMappingContext* MappingContext)
{
	// Set the default mapping context
	if (UEnhancedInputLocalPlayerSubsystem* Subsystem = ULocalPlayer::GetSubsystem<UEnhancedInputLocalPlayerSubsystem>(GetLocalPlayer()))
	{
		Subsystem->AddMappingContext(MappingContext, 0);
	}

	// Bind actions
	if (PlayerInputComponent)
	{
		PlayerInputComponent->BindAction(MoveAction, ETriggerEvent::Triggered, this, &UPlayerInputHandler_8937::Move);
		PlayerInputComponent->BindAction(LookAction, ETriggerEvent::Triggered, this, &UPlayerInputHandler_8937::Look);
	}
}

void UPlayerInputHandler_8937::Move(const FInputActionValue& Value)
{
	// input is a Vector2D
	FVector2D MovementVector = Value.Get<FVector2D>();

	// find out which way is forward
	const FRotator Rotation = GetOwner()->GetActorRotation();
	const FVector Forward = FRotationMatrix(Rotation).GetUnitAxis(EAxis::X);
	
	// find out which way is right
	const FVector Right = FRotationMatrix(Rotation).GetUnitAxis(EAxis::Y);

	// add movement 
	GetOwner()->AddMovementInput(Forward, MovementVector.Y);
	GetOwner()->AddMovementInput(Right, MovementVector.X);
}

void UPlayerInputHandler_8937::Look(const FInputActionValue& Value)
{
	// input is a Vector2D
	FVector2D LookAxisVector = Value.Get<FVector2D>();
	
	if (APawn* ControlledPawn = GetOwner())
	{
		ControlledPawn->AddControllerYawInput(LookAxisVector.X);
		ControlledPawn->AddControllerPitchInput(LookAxisVector.Y);
	}
}