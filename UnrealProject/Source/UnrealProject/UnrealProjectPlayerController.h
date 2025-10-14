#pragma once

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "UnrealProjectPlayerController.generated.h"

UCLASS()
class AUnrealProjectPlayerController : public APlayerController
{
	GENERATED_BODY()

public:
	AUnrealProjectPlayerController();

protected:
	virtual void SetupInputComponent() override;
	virtual void BeginPlay() override;

private:
	void MoveForward(float Value);
	void MoveRight(float Value);
	void LookUp(float Value);
	void Turn(float Value);

	// Example variables for input
	float MoveForwardInput;
	float MoveRightInput;
};