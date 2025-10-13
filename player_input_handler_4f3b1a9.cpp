// Fill the file with the C++ class definition
#include "CoreMinimal.h"
#include "GameFramework/Character.h"
#include "PlayerInputHandlerComponent.generated.h"

UCLASS(ClassGroup=(Custom), meta=(BlueprintSpawnableComponent))
class UNREALPROJECT_API UPlayerInputHandlerComponent : public UActorComponent
{
	GENERATED_BODY()

public:
	// Sets default values for this component's properties
	UPlayerInputHandlerComponent();

protected:
	// Called when the game starts
	virtual void BeginPlay() override;

public:
	// Called every frame
	virtual void TickComponent(float DeltaTime, ELevelTick TickType, FActorComponentTickFunction* ThisTickFunction) override;

	// Input Binding Functions
	void SetupInputBinding(class UInputComponent* PlayerInputComponent);

	// Example Input Actions
	void MoveForward(float Value);
	void MoveRight(float Value);
	void LookUp(float Value);
	void Turn(float Value);

private:
	ACharacter* GetOwningCharacter() const;
};