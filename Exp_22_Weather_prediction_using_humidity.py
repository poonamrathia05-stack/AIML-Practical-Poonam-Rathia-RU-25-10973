# Name - Poonam Rathia
# ERP Id- RU-25-10973
# Unit -4

# EXPERIMENT 22: Weather prediction using humidity and temperature
# A small rule-based probabilistic demonstration (not a real forecast model).
# Query/example: predict_weather(85, 32)

def predict_weather(humidity, temperature):
    """Return a simple weather label and confidence based on sample rules."""
    if not 0 <= humidity <= 100:
        raise ValueError("Humidity must be between 0 and 100 percent.")
    if humidity >= 80 and temperature >= 28:
        return "Rain likely", 0.80
    if humidity >= 70:
        return "Cloudy", 0.65
    if humidity < 40 and temperature >= 30:
        return "Hot and dry", 0.75
    return "Partly cloudy", 0.55

if __name__ == "__main__":
    humidity = 85
    temperature = 32
    label, confidence = predict_weather(humidity, temperature)
    print(f"Humidity: {humidity}%")
    print(f"Temperature: {temperature} C")
    print("Predicted condition:", label)
    print(f"Rule confidence: {confidence:.0%}")
