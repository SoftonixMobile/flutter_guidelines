///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'translations.g.dart';

// Path: <root>
class TranslationsFr with BaseTranslations<AppLocale, Translations> implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsFr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.fr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  );

	/// Metadata for the translations of <fr>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	late final TranslationsFr _root = this; // ignore: unused_field

	@override 
	TranslationsFr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsFr(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$fr common = _Translations$common$fr._(_root);
}

// Path: common
class _Translations$common$fr implements Translations$common$en {
	_Translations$common$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get languageLabel => 'Langue';
	@override String get darkModeLabel => 'Mode sombre';
	@override late final _Translations$common$language$fr language = _Translations$common$language$fr._(_root);
	@override late final _Translations$common$validators$fr validators = _Translations$common$validators$fr._(_root);
	@override String get close => 'Fermer';
	@override String get cancel => 'Annuler';
	@override String get apply => 'Appliquer';
	@override String get hidePassword => 'Masquer le mot de passe';
	@override String get noResults => 'Aucun résultat';
	@override String get remove => 'Supprimer';
	@override String get search => 'Rechercher';
	@override String get showPassword => 'Afficher le mot de passe';
	@override String get somethingWentWrong => 'Une erreur est survenue';
}

// Path: common.language
class _Translations$common$language$fr implements Translations$common$language$en {
	_Translations$common$language$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get english => 'Anglaise';
	@override String get french => 'Français';
}

// Path: common.validators
class _Translations$common$validators$fr implements Translations$common$validators$en {
	_Translations$common$validators$fr._(this._root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get required => 'Ce champ est obligatoire';
	@override String get email => 'Adresse e-mail invalide';
	@override String minLength({required Object min}) => 'Doit contenir au moins ${min} caractères';
	@override String maxLength({required Object max}) => 'Doit contenir au plus ${max} caractères';
}
