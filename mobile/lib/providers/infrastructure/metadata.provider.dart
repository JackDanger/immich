import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:immich_mobile/domain/models/config/app_config.dart';
import 'package:immich_mobile/domain/models/config/system_config.dart';
import 'package:immich_mobile/domain/models/metadata/system_metadata.dart';
import 'package:immich_mobile/domain/models/metadata_kind.dart';
import 'package:immich_mobile/infrastructure/repositories/cached_metadata.repository.dart';

final cachedMetadataRepositoryProvider = Provider.autoDispose<CachedMetadataRepository>(
  (_) => CachedMetadataRepository.instance,
);

final appConfigProvider = Provider.autoDispose<AppConfig>((ref) {
  return ref.watch(cachedMetadataRepositoryProvider).read(MetadataKind.appConfig);
});

final appConfigStreamProvider = StreamProvider.autoDispose<AppConfig>((ref) {
  return ref.watch(cachedMetadataRepositoryProvider).watch(MetadataKind.appConfig);
});

final systemConfigProvider = Provider.autoDispose<SystemConfig>((ref) {
  return ref.watch(cachedMetadataRepositoryProvider).read(MetadataKind.systemConfig);
});

final systemConfigStreamProvider = StreamProvider.autoDispose<SystemConfig>((ref) {
  return ref.watch(cachedMetadataRepositoryProvider).watch(MetadataKind.systemConfig);
});

final systemMetadataProvider = Provider.autoDispose<SystemMetadata>((ref) {
  return ref.watch(cachedMetadataRepositoryProvider).read(MetadataKind.systemMetadata);
});

final systemMetadataStreamProvider = StreamProvider.autoDispose<SystemMetadata>((ref) {
  return ref.watch(cachedMetadataRepositoryProvider).watch(MetadataKind.systemMetadata);
});
