import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zr_tech_app/services/site_updates_service.dart';

void main() {
  test('a reported comment stays hidden after an app restart', () async {
    SharedPreferences.setMockInitialValues({});
    SiteUpdatesService.hiddenCommentIds.clear();
    await SiteUpdatesService.hideComment('c1');
    await SiteUpdatesService.hideComment('c2');

    // Restart: memory is lost, the device storage is kept.
    SiteUpdatesService.hiddenCommentIds.clear();
    SharedPreferences.resetStatic();
    await SiteUpdatesService.loadHiddenComments();

    expect(SiteUpdatesService.hiddenCommentIds, {'c1', 'c2'});
  });
}
