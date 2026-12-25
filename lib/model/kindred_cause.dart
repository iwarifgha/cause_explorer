class KindredCause {
  const KindredCause(
    this.title,
    this.category,
    this.description,
    this.image,
    this.raised,
    this.goal,
    this.progress,
    this.location, {
    this.favorite = false,
  });

  final String title;
  final String category;
  final String description;
  final String image;
  final String raised;
  final String goal;
  final int progress;
  final String location;
  final bool favorite;

  KindredCause copyWith({
    String? title,
    String? category,
    String? description,
    String? image,
    String? raised,
    String? goal,
    int? progress,
    String? location,
    bool? favorite,
  }) => KindredCause(
    title ?? this.title,
    category ?? this.category,
    description ?? this.description,
    image ?? this.image,
    raised ?? this.raised,
    goal ?? this.goal,
    progress ?? this.progress,
    location ?? this.location,
    favorite: favorite ?? this.favorite,
  );
}

const waterImg =
    'https://lh3.googleusercontent.com/aida/ALJJyrBlk3kTeNWDHbaGiyUSZUvwFIpFlqZ_O_4U1MW2fAh2c2_VTT6QlMZtD3ww-E5WnQw9ZhwOZb8LyladODpAsR-MIm1dh-W6SEHVzrX313FuqR_W9lVfk4D9NZFUMozoSSrYHQoL3_R-RTQ0GYzQ-z-ZY3EfGRCYGwn6kAfTLo2yMaT3t_-6IqUfzdY2YczK9u8QdslYJiftb8dxYECKHJhhQOIuIYUp_JwhJX5VVC031p9Z7Vm2pHSgH2Of';
const schoolImg =
    'https://lh3.googleusercontent.com/aida/ALJJyrAGDltazsOeiSFPiYEG7gweShlil3rQ_RM2abcUlrevOcnLc0roZy1f66JJNSo-9Lf4t0v-4SDzue2CQ_3TgRSdaS1FN0hCJL7HMMp46JaXXLrSDFSJMrOmDnK2YW3ViyPfp-CLUqL-0AADfHDdUuwHgVBw04L-3kCMZehHJU6QYUg9hpfSXDdxzOwsS65Hk4nIQAEbpDvOq1Idu7WEShCv_fTKP0Y3PdLcFlnB1OabqJT-bZ373170iZqbxg';
const forestImg =
    'https://lh3.googleusercontent.com/aida/ALJJyrBYCT3-7EsHOl3sz57fSlrH5rglCfnG6CaEt5QK6pZiXeL0d0gt7_XMFxHRq20NAqmHqusXcmGZOdVScEPry0ApGU8F3tIq8MLiVw6cYaY-W4No06cn768t4843BFNcSNus1thwpALFVxYbIvc58_6xMqVYDKf4HjLhsDwrAUUUvIdjeALnvcYE2JP1xepnoikl0mylOfK6iEp_SUURn00iL7bjvRmBMNjlqn2aLehZNl-NG29c3WE_';
const clinicImg =
    'https://lh3.googleusercontent.com/aida/ALJJyrC1xruD5dge7J57AJQQbvmVhiCaNRr_RK2DOkHGo1plkfDEaKDohJpB_9p8SZwd6eXxESFvaydb7DSvnxhZ5JesEyyfG3q7vgyvj5Fn9hnj0OLcPHzu8O7Mi-3mmOEa1TV4vkQYHjk16RjvlwnUxz4X0cLCaIjYx3_czDEiBPqyXDs2NJ8CR2HerJrB3LDeW4lF-LW0IW6uev1xFd3-r5Ulp5OiAKNWpAlZLEhzza0PcnZmZE6OcscyrS5JIU4';
const harvestImg =
    'https://lh3.googleusercontent.com/aida/ALJJyrBwmXuvbjrzzLruWjKGYJGIlJc3SNJSWbnG3l1IUvS9U70s7GboPj6mlTs0VVIVUkwQAqzAPk8-uSfdoqQl4PONgI3tnoYnu9agz-WD-nxXWgHxWqpxAwuxjJOMilaI4f9DBmLngLQi3ViLF8fdhx27Oj1I5kGrsdwxmrDSiXTJRDCnvKx4UBzxpUWKqNMStLLWYdPOP4F95AmY7gV0rYfjFFrGckjzyrucTDVX0605ZUcYvjy5q5vGtNKDkXg';

const kindredCauses = <KindredCause>[
  KindredCause(
    'Clean Water for Turkana',
    'Clean Water',
    'Solar-powered boreholes bringing safe drinking water to 1,400 pastoralist families.',
    waterImg,
    '18,450',
    '25,000',
    74,
    'Turkana County, Kenya',
    favorite: true,
  ),
  KindredCause(
    'Solar Classrooms Initiative',
    'Education',
    'Off-grid solar lighting and digital learning kits for 12 rural primary schools.',
    schoolImg,
    '14,200',
    '20,000',
    71,
    'Northern Kenya',
  ),
  KindredCause(
    'Reforest Amazonia',
    'Climate',
    'Restoring 400 hectares of native rainforest corridors alongside indigenous land stewards.',
    forestImg,
    '32,500',
    '50,000',
    65,
    'Amazonas, Brazil',
    favorite: true,
  ),
  KindredCause(
    'Mobile Maternal Clinics',
    'Healthcare',
    'Equipping rural midwives with portable ultrasound kits and safe delivery supplies.',
    clinicImg,
    '9,800',
    '18,000',
    54,
    'Turkana County, Kenya',
  ),
  KindredCause(
    'Urban Harvest Network',
    'Climate',
    'Transforming vacant city lots into neighborhood food forests and youth workshops.',
    harvestImg,
    '6,200',
    '12,000',
    52,
    'Nairobi, Kenya',
  ),
];
