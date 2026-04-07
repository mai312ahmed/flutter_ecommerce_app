class OnboardingItem {
  final String title;
  final String subtitle;
  final String image;

  OnboardingItem({
    required this.title,
    required this.subtitle,
    required this.image,
  });
}

final List<OnboardingItem> onboardingItems = [
  OnboardingItem(
    title: 'onboarding.title_1',
    subtitle: 'onboarding.subtitle_1',
    image:
        'https://images.unsplash.com/photo-1483985988355-763728e1935b?ixlib=rb-4.0.3&auto=format&fit=contain&w=500&q=80',
  ),
  OnboardingItem(
    title: 'onboarding.title_2',
    subtitle: 'onboarding.subtitle_2',
    image:
        'https://images.unsplash.com/photo-1556740738-b6a63e27c4df?ixlib=rb-4.0.3&auto=format&fit=contain&w=500&q=80',
  ),
  OnboardingItem(
    title: 'onboarding.title_3',
    subtitle: 'onboarding.subtitle_3',
    image:
        'https://images.unsplash.com/photo-1586880244406-55983627908c?ixlib=rb-4.0.3&auto=format&fit=contain&w=500&q=80',
  ),
];
