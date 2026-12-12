class TaxiFareCalculator {
  static double calculateFare({
    required double distanceKm,
    required double trafficMinutes,
  }) {
    if (distanceKm <= 0) {
      return 0.0;
    }

    double fare = 35.0; // กิโลเมตรแรก

    if (distanceKm > 1) {
      final double tier1to10 = (distanceKm.clamp(1.0, 10.0)) - 1.0;
      fare += tier1to10 * 6.50;
    }

    if (distanceKm > 10) {
      final double tier10to20 = (distanceKm.clamp(10.0, 20.0)) - 10.0;
      fare += tier10to20 * 7.00;
    }

    if (distanceKm > 20) {
      final double tier20to40 = (distanceKm.clamp(20.0, 40.0)) - 20.0;
      fare += tier20to40 * 8.00;
    }

    if (distanceKm > 40) {
      final double tier40to60 = (distanceKm.clamp(40.0, 60.0)) - 40.0;
      fare += tier40to60 * 8.50;
    }

    if (distanceKm > 60) {
      final double tier60to80 = (distanceKm.clamp(60.0, 80.0)) - 60.0;
      fare += tier60to80 * 9.00;
    }

    if (distanceKm > 80) {
      final double over80 = distanceKm - 80.0;
      fare += over80 * 10.50;
    }

    final double safeTrafficMinutes = trafficMinutes < 0 ? 0.0 : trafficMinutes;
    fare += safeTrafficMinutes * 3.00;

    return fare;
  }
}
