void main() {
  double celsius = 25.0;
  double fahrenheit = 100.0;

  print('--- Temperature Converter ---');

  double convertedToF = celsiusToFahrenheit(celsius);
  print('${celsius}°C = ${convertedToF.toStringAsFixed(1)}°F');

  double convertedToC = fahrenheitToCelsius(fahrenheit);
  print('${fahrenheit}°F = ${convertedToC.toStringAsFixed(1)}°C');

//describe weather conditions
  describeWeather(celsius);
  describeWeather(fahrenheit);
}

double celsiusToFahrenheit(double celsius) {
  return (celsius * 9/5) + 32;
}

double fahrenheitToCelsius(double fahrenheit) {
  return (fahrenheit - 32) * 5/9;
}

void describeWeather(double celsius) {
  String description;
  String activity;

// control flow to determine weather  description
  if (celsius < 0) {
    description = 'Freezing';
    activity = 'Stay warm indoors';
  } else if (celsius < 10) {
    description = 'Cold';
    activity = 'Wear a jacket';
  } else if (celsius < 20) {
    description = 'Cool';
    activity = 'Perfect for a walk';
  } else if (celsius < 30) {
    description = 'Warm';
    activity = 'Great for outdoor activities';
  } else {
    description = 'Hot';
    activity = 'Stay hydrated and avoid midday sun';
  }

  print('${celsius.toStringAsFixed(1)}°C: $description - $activity');
}