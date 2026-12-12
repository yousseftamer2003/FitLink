import 'package:fitlink_user/features/auth/domain/entities/user_entity.dart';
import 'package:fitlink_user/features/profile/domain/profile_completion.dart';
import 'package:flutter_test/flutter_test.dart';

UserEntity _user({
  String phone = '01012345678',
  String? gender = 'male',
  String? birthDate = '2004-05-05',
  double? height = 178,
  double? weight = 74,
  String? goal = 'Build muscle',
  String? experienceLevel = 'beginner',
}) {
  return UserEntity(
    id: 'u1',
    name: 'Marwan',
    phone: phone,
    role: UserRole.user,
    email: 'marwangaber0505@gmail.com',
    gender: gender,
    birthDate: birthDate,
    height: height,
    weight: weight,
    goal: goal,
    experienceLevel: experienceLevel,
  );
}

void main() {
  group('ProfileCompletion', () {
    test('a filled member profile is complete', () {
      expect(ProfileCompletion.isComplete(_user()), isTrue);
      expect(ProfileCompletion.missingFields(_user()), isEmpty);
    });

    test('an account that only has Google data is incomplete', () {
      // This is what the server returns for a brand new Google account: a
      // name, an email and a photo, and nothing else.
      final googleUser = _user(
        phone: '',
        gender: null,
        birthDate: null,
        height: null,
        weight: null,
        goal: null,
        experienceLevel: null,
      );

      expect(ProfileCompletion.isComplete(googleUser), isFalse);
      expect(
        ProfileCompletion.missingFields(googleUser),
        ProfileCompletion.requiredFields,
      );
    });

    test('missing fields come back in the order the screen asks for them', () {
      final user = _user(phone: '', height: null, goal: null);

      expect(ProfileCompletion.missingFields(user), [
        ProfileField.phone,
        ProfileField.height,
        ProfileField.goal,
      ]);
    });

    test('a blank string counts as missing, a zero measurement too', () {
      final user = _user(phone: '   ', gender: '', height: 0, weight: 0);

      expect(ProfileCompletion.missingFields(user), [
        ProfileField.phone,
        ProfileField.gender,
        ProfileField.height,
        ProfileField.weight,
      ]);
    });
  });
}
