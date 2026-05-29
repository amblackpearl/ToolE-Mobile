import '../models/calculation_result.dart';

class CasClient {
  const CasClient();

  Future<CalculationResult> solveSymbolic(String input) async {
    return const CalculationResult(error: 'This requires the advanced solver.');
  }
}
