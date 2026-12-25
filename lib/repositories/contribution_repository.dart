import 'package:cause_explorer/model/api_result.dart';
import 'package:cause_explorer/model/contribution.dart';

class ContributionRepository {
  Future<ApiResult<List<Contribution>>> fetchContributions() async =>
      const Success<List<Contribution>>([
        Contribution(
          causeTitle: 'Clean Water for Turkana',
          date: 'Dec 18, 2026',
          reference: 'KND-2026-8419',
          status: 'Successful',
        ),
        Contribution(
          causeTitle: 'Solar Classrooms Initiative',
          date: 'Dec 19, 2026',
          reference: 'KND-2026-8455',
          status: 'Pending',
        ),
        Contribution(
          causeTitle: 'Reforest Amazonia',
          date: 'Nov 28, 2026',
          reference: 'KND-2026-7902',
          status: 'Successful',
        ),
        Contribution(
          causeTitle: 'Mobile Maternal Clinics',
          date: 'Nov 14, 2026',
          reference: 'KND-2026-7611',
          status: 'Failed',
        ),
      ]);
}
