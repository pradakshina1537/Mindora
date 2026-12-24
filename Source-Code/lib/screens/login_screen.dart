import 'package:material_ui/material_ui.dart';

import '../app/app_state.dart';
import '../models/learner_profile.dart';
import '../widgets/heritage_logo.dart';

enum _LoginTabMode { signIn, createAccount }

/// Offline-first login and registration screen featuring [HeritageLogo.hero],
/// Create Account / Sign In toggle, 6-avatar picker, optional 4-digit PIN
/// validation, and quick-switch cards for saved profiles.
class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    required this.profiles,
    required this.onRegister,
    required this.onSignIn,
    required this.onGuestSignIn,
    this.initialName = '',
  });

  final List<LearnerProfile> profiles;
  final Future<AuthResult> Function({
    required String displayName,
    required LearnerAvatar avatar,
    String? pin,
  }) onRegister;
  final Future<AuthResult> Function({
    required String profileId,
    String? pin,
  }) onSignIn;
  final Future<AuthResult> Function() onGuestSignIn;
  final String initialName;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _createFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> _pinPromptFormKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  final TextEditingController _createPinController = TextEditingController();
  final TextEditingController _verifyPinController = TextEditingController();

  late _LoginTabMode _mode;
  LearnerAvatar _selectedAvatar = LearnerAvatar.architect;
  bool _obscureCreatePin = true;
  bool _obscureVerifyPin = true;
  bool _isBusy = false;
  String? _errorMessage;
  LearnerProfile? _pendingPinProfile;

  List<LearnerProfile> get _savedProfiles => widget.profiles;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName);
    _mode = _savedProfiles.isNotEmpty
        ? _LoginTabMode.signIn
        : _LoginTabMode.createAccount;
  }

  @override
  void didUpdateWidget(covariant LoginScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_savedProfiles.isEmpty && _mode == _LoginTabMode.signIn) {
      _mode = _LoginTabMode.createAccount;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _createPinController.dispose();
    _verifyPinController.dispose();
    super.dispose();
  }

  void _switchMode(_LoginTabMode nextMode) {
    setState(() {
      _mode = nextMode;
      _errorMessage = null;
      _pendingPinProfile = null;
      _verifyPinController.clear();
    });
  }

  Future<void> _submitCreateAccount() async {
    if (!(_createFormKey.currentState?.validate() ?? false)) return;
    setState(() {
      _isBusy = true;
      _errorMessage = null;
    });

    final rawPin = _createPinController.text.trim();
    final result = await widget.onRegister(
      displayName: _nameController.text.trim(),
      avatar: _selectedAvatar,
      pin: rawPin.isEmpty ? null : rawPin,
    );

    if (!mounted) return;
    setState(() {
      _isBusy = false;
      if (!result.success) {
        _errorMessage = result.errorMessage ?? 'Unable to create profile.';
      }
    });
  }

  Future<void> _handleProfileCardTap(LearnerProfile profile) async {
    if (profile.hasPin) {
      setState(() {
        _pendingPinProfile = profile;
        _verifyPinController.clear();
        _errorMessage = null;
      });
      return;
    }

    setState(() {
      _isBusy = true;
      _errorMessage = null;
    });

    final result = await widget.onSignIn(profileId: profile.id);
    if (!mounted) return;
    setState(() {
      _isBusy = false;
      if (!result.success) {
        _errorMessage = result.errorMessage ?? 'Sign in failed.';
      }
    });
  }

  Future<void> _submitPinSignIn() async {
    final profile = _pendingPinProfile;
    if (profile == null) return;
    if (!(_pinPromptFormKey.currentState?.validate() ?? false)) return;

    setState(() {
      _isBusy = true;
      _errorMessage = null;
    });

    final result = await widget.onSignIn(
      profileId: profile.id,
      pin: _verifyPinController.text.trim(),
    );

    if (!mounted) return;
    setState(() {
      _isBusy = false;
      if (!result.success) {
        _errorMessage = result.errorMessage ?? 'Incorrect 4-digit PIN.';
      }
    });
  }

  Future<void> _handleGuestSignIn() async {
    setState(() {
      _isBusy = true;
      _errorMessage = null;
    });

    final result = await widget.onGuestSignIn();
    if (!mounted) return;
    setState(() {
      _isBusy = false;
      if (!result.success) {
        _errorMessage = result.errorMessage ?? 'Guest sign in failed.';
      }
    });
  }

  String? _validateOptionalPin(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return null;
    if (!LearnerProfile.isValidPin(trimmed)) {
      return 'Enter exactly 4 numeric digits or leave blank';
    }
    return null;
  }

  String? _validateRequiredPin(String? value) {
    final trimmed = value?.trim() ?? '';
    if (!LearnerProfile.isValidPin(trimmed)) {
      return 'Enter your 4-digit numeric PIN';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      const Center(child: HeritageLogo.hero(size: 72)),
                      const SizedBox(height: 16),
                      SegmentedButton<_LoginTabMode>(
                        key: const Key('login_mode_toggle'),
                        segments: const <ButtonSegment<_LoginTabMode>>[
                          ButtonSegment<_LoginTabMode>(
                            value: _LoginTabMode.signIn,
                            icon: Icon(Icons.login_outlined),
                            label: Text('Sign In'),
                          ),
                          ButtonSegment<_LoginTabMode>(
                            value: _LoginTabMode.createAccount,
                            icon: Icon(Icons.person_add_outlined),
                            label: Text('Create Account'),
                          ),
                        ],
                        selected: <_LoginTabMode>{_mode},
                        onSelectionChanged: _isBusy
                            ? null
                            : (selection) => _switchMode(selection.first),
                      ),
                      if (_errorMessage != null) ...<Widget>[
                        const SizedBox(height: 14),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: colors.errorContainer,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: <Widget>[
                              Icon(
                                Icons.error_outline,
                                color: colors.onErrorContainer,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  _errorMessage!,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colors.onErrorContainer,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      const SizedBox(height: 18),
                      if (_mode == _LoginTabMode.createAccount)
                        _buildCreateAccountForm(theme)
                      else
                        _buildSignInPanel(theme),
                      const SizedBox(height: 14),
                      const Divider(),
                      const SizedBox(height: 8),
                      OutlinedButton.icon(
                        key: const Key('guest_signin_button'),
                        onPressed: _isBusy ? null : _handleGuestSignIn,
                        icon: const Icon(Icons.explore_outlined),
                        label: const Text('Continue as Guest'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCreateAccountForm(ThemeData theme) {
    final colors = theme.colorScheme;
    return Form(
      key: _createFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          TextFormField(
            key: const Key('create_name_field'),
            controller: _nameController,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'Explorer Name',
              hintText: 'e.g., Aarav or Meera',
              prefixIcon: Icon(Icons.person_outline),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter an explorer name';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          Text(
            'Choose Your Heritage Avatar',
            style: theme.textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: LearnerAvatar.options.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 1.5,
            ),
            itemBuilder: (context, index) {
              final avatar = LearnerAvatar.options[index];
              final isSelected = _selectedAvatar == avatar;
              return InkWell(
                key: Key('avatar_option_${avatar.id}'),
                borderRadius: BorderRadius.circular(14),
                onTap: _isBusy
                    ? null
                    : () => setState(() => _selectedAvatar = avatar),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? colors.primaryContainer
                        : colors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isSelected
                          ? colors.primary
                          : colors.outlineVariant,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Icon(
                        avatar.icon,
                        color: isSelected
                            ? colors.onPrimaryContainer
                            : colors.onSurfaceVariant,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        avatar.label,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.labelSmall?.copyWith(
                          fontWeight:
                              isSelected ? FontWeight.w700 : FontWeight.w500,
                          color: isSelected
                              ? colors.onPrimaryContainer
                              : colors.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            key: const Key('create_pin_field'),
            controller: _createPinController,
            keyboardType: TextInputType.number,
            obscureText: _obscureCreatePin,
            maxLength: 4,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => _submitCreateAccount(),
            decoration: InputDecoration(
              labelText: 'Optional 4-Digit PIN',
              hintText: 'Leave blank for quick entry',
              prefixIcon: const Icon(Icons.lock_outline),
              suffixIcon: IconButton(
                tooltip: _obscureCreatePin ? 'Show PIN' : 'Hide PIN',
                icon: Icon(
                  _obscureCreatePin
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
                onPressed: () {
                  setState(() => _obscureCreatePin = !_obscureCreatePin);
                },
              ),
            ),
            validator: _validateOptionalPin,
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            key: const Key('create_submit_button'),
            onPressed: _isBusy ? null : _submitCreateAccount,
            icon: const Icon(Icons.check_circle_outline),
            label: const Text('Start Heritage Quiz'),
          ),
        ],
      ),
    );
  }

  Widget _buildSignInPanel(ThemeData theme) {
    final colors = theme.colorScheme;
    if (_savedProfiles.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: colors.outlineVariant),
        ),
        child: Column(
          children: <Widget>[
            Icon(Icons.group_outlined, size: 32, color: colors.primary),
            const SizedBox(height: 8),
            Text(
              'No saved explorer profiles yet',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Create a profile to save XP, badges, and streaks, or continue as Guest.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            FilledButton.tonal(
              onPressed: () => _switchMode(_LoginTabMode.createAccount),
              child: const Text('Create First Profile'),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          'Quick Switch Saved Profiles',
          style: theme.textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        ..._savedProfiles.map((profile) {
          final isPending = _pendingPinProfile?.id == profile.id;
          final rank = AppState.rankTitleForXp(profile.totalXp);
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Card(
              key: Key('quick_switch_card_${profile.id}'),
              color: isPending
                  ? colors.primaryContainer.withValues(alpha: 0.55)
                  : colors.surfaceContainerLow,
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: _isBusy ? null : () => _handleProfileCardTap(profile),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: <Widget>[
                      CircleAvatar(
                        backgroundColor: colors.primaryContainer,
                        foregroundColor: colors.onPrimaryContainer,
                        child: Icon(profile.avatar.icon),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Row(
                              children: <Widget>[
                                Flexible(
                                  child: Text(
                                    profile.displayName,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                if (profile.isGuest) ...<Widget>[
                                  const SizedBox(width: 6),
                                  Chip(
                                    label: const Text('Guest'),
                                    visualDensity: VisualDensity.compact,
                                    padding: EdgeInsets.zero,
                                  ),
                                ],
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '$rank • ${profile.totalXp} XP • ${profile.streakCount}d streak',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        profile.hasPin
                            ? Icons.lock_outline
                            : Icons.arrow_forward_ios_rounded,
                        size: 18,
                        color: colors.primary,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
        if (_pendingPinProfile != null) ...<Widget>[
          const SizedBox(height: 6),
          Form(
            key: _pinPromptFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                TextFormField(
                  key: const Key('verify_pin_field'),
                  controller: _verifyPinController,
                  keyboardType: TextInputType.number,
                  obscureText: _obscureVerifyPin,
                  maxLength: 4,
                  autofocus: true,
                  onFieldSubmitted: (_) => _submitPinSignIn(),
                  decoration: InputDecoration(
                    labelText: 'Enter PIN for ${_pendingPinProfile!.displayName}',
                    prefixIcon: const Icon(Icons.pin_outlined),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureVerifyPin
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                      onPressed: () {
                        setState(() => _obscureVerifyPin = !_obscureVerifyPin);
                      },
                    ),
                  ),
                  validator: _validateRequiredPin,
                ),
                const SizedBox(height: 8),
                Row(
                  children: <Widget>[
                    TextButton(
                      onPressed: _isBusy
                          ? null
                          : () => setState(() {
                                _pendingPinProfile = null;
                                _errorMessage = null;
                              }),
                      child: const Text('Cancel'),
                    ),
                    const Spacer(),
                    FilledButton.icon(
                      key: const Key('verify_pin_submit_button'),
                      onPressed: _isBusy ? null : _submitPinSignIn,
                      icon: const Icon(Icons.lock_open_outlined),
                      label: const Text('Unlock & Sign In'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
