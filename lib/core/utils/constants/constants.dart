import 'package:scaner/core/utils/cubits/theme/theme_cubit.dart';
import 'package:scaner/core/utils/constants/translations.dart';

TranslationModel appTranslation() =>
    ThemeCubit().translationModel ?? TranslationModel.fromJson({});
