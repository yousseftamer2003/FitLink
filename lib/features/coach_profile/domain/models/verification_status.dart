enum VerificationStatus {
  pending,
  verified;

  String get label => switch (this) {
        VerificationStatus.pending => 'Pending',
        VerificationStatus.verified => 'Verified',
      };
}
