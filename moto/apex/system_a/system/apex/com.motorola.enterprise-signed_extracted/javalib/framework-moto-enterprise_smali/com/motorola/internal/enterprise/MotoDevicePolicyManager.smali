.class public Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;
.super Ljava/lang/Object;
.source "MotoDevicePolicyManager.java"


# static fields
.field public static final whitelist APN_SETTINGS:Ljava/lang/String; = "apn_settings"

.field public static final whitelist AUTO_ROTATION_POLICY:Ljava/lang/String; = "auto_rotation_policy"

.field public static final whitelist BATTERY_OPTIMIZATION:Ljava/lang/String; = "battery_optimization"

.field public static final whitelist BIOMETRIC_FACE_AUTH_CONTROL:Ljava/lang/String; = "biometric_face_auth_control"

.field public static final whitelist BT_PROFILES_PAN_DISABLED:Ljava/lang/String; = "bt_profiles_pan_disabled"

.field public static final whitelist CLEAR_CACHE_BLOCKED:Ljava/lang/String; = "clear_cache_blocked"

.field public static final whitelist CLEAR_DATA_BLOCKED:Ljava/lang/String; = "clear_data_blocked"

.field public static final whitelist CUSTOM_KEY_BEHAVIOR_BROADCAST_INTENT:I = 0x2

.field public static final whitelist CUSTOM_KEY_BEHAVIOR_LAUNCH_APP:I = 0x1

.field public static final whitelist CUSTOM_KEY_BEHAVIOR_NONE:I = 0x0

.field private static final blacklist DEBUG:Z

.field public static final whitelist DEVICE_KEY_REMAPPING_LONG_PRESS_ON_POWER_KEY:Ljava/lang/String; = "device_key_remapping_long_press_on_power_key"

.field public static final whitelist DISABLE_SIM_CARDS:Ljava/lang/String; = "disable_sim_cards"

.field public static final whitelist DISABLE_WIFI_QR_CODE_SHARING:Ljava/lang/String; = "disable_wifi_qr_code_sharing"

.field public static final whitelist DISALLOW_BATTERY_SAVER:Ljava/lang/String; = "disallow_battery_saver"

.field public static final whitelist DISALLOW_BRIGHTNESS:Ljava/lang/String; = "disallow_brightness"

.field public static final whitelist DISALLOW_EMERGENCY_DIALER:Ljava/lang/String; = "disallow_emergency_dialer"

.field public static final whitelist DISALLOW_LOCKSCREN_CUSTOMIZATION:Ljava/lang/String; = "disallow_lockscreen_customization"

.field public static final whitelist DISALLOW_NAVIGATION_MODE:Ljava/lang/String; = "disallow_navigation_mode"

.field public static final whitelist DISALLOW_NFC_STATE_CHANGE:Ljava/lang/String; = "no_state_change_nfc"

.field public static final whitelist DISALLOW_POWER_OFF:Ljava/lang/String; = "disallow_power_off"

.field public static final whitelist DISALLOW_RECENT_APPS:Ljava/lang/String; = "disallow_recent_apps"

.field public static final whitelist DISALLOW_RED_KEY:Ljava/lang/String; = "disallow_red_key"

.field public static final whitelist DISALLOW_SAFE_MODE:Ljava/lang/String; = "disallow_safe_mode"

.field public static final whitelist DISALLOW_SOUND:Ljava/lang/String; = "disallow_sound_control"

.field public static final whitelist DISALLOW_VIBRATION:Ljava/lang/String; = "disallow_vibration_control"

.field public static final whitelist DISALLOW_WIFI_CONNECTION_BY_SSID:Ljava/lang/String; = "no_wifi_connection_by_ssid"

.field public static final whitelist DISALLOW_WIFI_UNSECURE_NETWORKS:Ljava/lang/String; = "disallow_wifi_unsecure_networks"

.field public static final whitelist DISPLAY_ALWAYS_ON_WHILE_CHARGING:Ljava/lang/String; = "display_always_on_while_charging"

.field public static final whitelist DOUBLE_PRESS_POWER_KEY:Ljava/lang/String; = "double_press_power_key"

.field public static final whitelist DOUBLE_PRESS_RED_KEY:Ljava/lang/String; = "double_press_red_key"

.field public static final whitelist ENTERPRISE_APP_INTENT:Ljava/lang/String; = "ACTION_ENTERPRISE"

.field public static final whitelist ENTERPRISE_DOUBLE_TAP_DISABLED:I = 0x0

.field public static final whitelist ENTERPRISE_DOUBLE_TAP_ENABLED:I = 0x1

.field public static final whitelist ENTERPRISE_DOUBLE_TAP_POWER_GESTURE_SETTING:Ljava/lang/String; = "enterprise_double_tap_power_setting"

.field public static final whitelist ESIM_ONLY_ENFORCED:Ljava/lang/String; = "esim_only_enforced"

.field public static final whitelist EXTRA_MOTO_DEVICE_ADMIN:Ljava/lang/String; = "moto.app.extra.MOTO_DEVICE_ADMIN"

.field public static final whitelist FDR_POLICY_ON_COPE:Ljava/lang/String; = "fdr_policy_on_cope"

.field public static final whitelist FIREWALL:Ljava/lang/String; = "firewall"

.field public static final whitelist FIREWALL_BY_APP_CONNECTION:Ljava/lang/String; = "firewall_by_app_connection"

.field public static final whitelist FOTA_AUTO_UPDATE_OVER_ANY_DATA_NETWORK:Ljava/lang/String; = "fota_auto_update_over_any_data_network"

.field public static final whitelist INVALID_PORT:I = -0x1

.field public static final whitelist LONG_PRESS_POWER_KEY:Ljava/lang/String; = "long_press_power_key"

.field public static final whitelist LONG_PRESS_RED_KEY:Ljava/lang/String; = "long_press_red_key"

.field public static final whitelist MOBILE_DATA_SECURITY:Ljava/lang/String; = "mobile_data_security"

.field public static final whitelist MOTO_EXTRA_RESTRICTION:Ljava/lang/String; = "moto.app.extra.RESTRICTION"

.field public static final whitelist NETWORK_CONTROL_MOBILE_DATA_ALWAYS_ON:Ljava/lang/String; = "mobile_data_always_on"

.field public static final whitelist NETWORK_CONTROL_MOBILE_DATA_RESTRICTED:Ljava/lang/String; = "mobile_data_restricted"

.field public static final whitelist NETWORK_CONTROL_WIFI_ALWAYS_OFF:Ljava/lang/String; = "wifi_always_off"

.field public static final whitelist NETWORK_CONTROL_WIFI_RESTRICTED:Ljava/lang/String; = "wifi_restricted"

.field public static final whitelist NFC_ALWAYS_OFF:Ljava/lang/String; = "nfc_state_always_off"

.field public static final whitelist NFC_ERROR:I = -0x1

.field public static final whitelist NFC_STATE_ALWAYS_OFF:I = 0x2

.field public static final whitelist NFC_STATE_ALWAYS_ON:I = 0x1

.field public static final whitelist NFC_STATE_USER_DEFINED:I = 0x3

.field public static final whitelist POLICY_STATUS:Ljava/lang/String; = "policy_status"

.field public static final whitelist PROXY:Ljava/lang/String; = "proxy"

.field public static final whitelist READY_FOR_SCREEN_TIMEOUT_DEFAULT:I = 0x0

.field public static final whitelist READY_FOR_STATE_FEATURE_DEFAULT:I = 0x3

.field public static final whitelist READY_FOR_STATE_FEATURE_DISABLED:I = 0x2

.field public static final whitelist READY_FOR_STATE_FEATURE_ENABLED:I = 0x1

.field public static final whitelist SCREEN_SAVER:Ljava/lang/String; = "screen_saver"

.field public static final whitelist SECURE_LOCKED:Ljava/lang/String; = "secure_locked"

.field public static final whitelist SHOW_DEVICE_CONTROLS:Ljava/lang/String; = "show_device_controls"

.field public static final whitelist SHOW_DEVICE_CONTROLS_ALWAYS_ON:Ljava/lang/String; = "show_device_controls_always_on"

.field public static final whitelist SHOW_WALLET:Ljava/lang/String; = "show_wallet"

.field public static final whitelist SIDE_KEY:Ljava/lang/String; = "side_key"

.field public static final whitelist SIM_SLOT_CONTROL:Ljava/lang/String; = "sim_slot_control"

.field public static final whitelist SINGLE_PRESS_RED_KEY:Ljava/lang/String; = "single_press_red_key"

.field private static final blacklist TAG:Ljava/lang/String;

.field public static final whitelist WIFI_RESTRICTION_ALLOWLIST_ACTIVATED:I = 0x1

.field public static final whitelist WIFI_RESTRICTION_BLOCKLIST_ACTIVATED:I = 0x2

.field public static final whitelist WIFI_RESTRICTION_DEACTIVATED:I


# instance fields
.field private final blacklist mContext:Landroid/content/Context;

.field private final blacklist mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

.field private final blacklist mToken:Landroid/os/IBinder;


# direct methods
.method public static synthetic blacklist $r8$lambda$-PqwrWkIB_WT3FWy9hFb-WBxPqk(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;I)Ljava/lang/Integer;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$getLockScreenFeatureCustomizationStatus$23(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$0MvmxQ3vwJIWoripsdTyWhF2IOU(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isSimDisableForSlot$70(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$2AIG9dZ3kTKuKC3SR_ncixHg1xI(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Ljava/util/List;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$setForceStopControlPolicy$46(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$2q7HJS25fkjF1XwepHkjip7zlrE(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$setAutoPowerOff$60(Z)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$3X-y4yerHtFCQt8TA8aH7atRdro(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Landroid/os/Bundle;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$disallowClearCacheForPackages$50(Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$3b9msyg2pWU233mBeEyoxkNpg3Q(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isDisableWifiQRCodeSharingEnforced$43()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$4Tcl0lThQjW-_CNTyfURW-UnDAA(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Landroid/net/Uri;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$setWallpaper$29(Landroid/net/Uri;I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$5H9WlSuU-jqIsmEr07xD_LRKG34(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isSafeModeDisabled$5()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$5KN_INREsvWsgoxoKs-4O2uNJJk(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$setNavigationModePolicy$16(I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$5OFXWlqV4eFlu2wk7Qy6bfBPAeA(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isSoundControlUserRestricted$13()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$5bXF7Rh5qy0L__cE7f5dwZKme-4(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$setTimeFormat$25(I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$6QgUwjFaJYICjwy-bZ_RgdI880k(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Landroid/content/pm/ApplicationInfo;I)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$canStopService$47(Landroid/content/pm/ApplicationInfo;I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$6o7avI3fh6XMW1SQJzOhxwdChzk(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isFdrOnCopePolicyEnabled$26()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$8CY9ftFnHXKdUneotYTB1HJ6P9Y(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isEsimOnlyRestrictionEnabledForSlot$58(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$AKHyqyZo0grhKq9k6D6m-aVQmQQ(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isDisallowedQuickSettingsOnLockScreen$21()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$BcL_35c3_yzcEaNcAlsDDIIqA8U(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$setSafeModeDisabled$4(Z)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$Bg2k9p13KYDacfM86Ldw48X8coc(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isSubscriptionLockedByEnterprise$71(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$D7F_RiSSsaZJ2nmrZup0a2LAEHQ(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$setGridLayout$75(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$E7RO2oSz4OVzT8cyuFdAuNpbgv4(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;[Landroid/os/Bundle;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$setContacts$67([Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$FEL6oIl7hbBj-JoH4RQ1HAZEK7g(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;[Ljava/lang/String;I)[Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isUnderCallAndMessagePolicy$77([Ljava/lang/String;I)[Z

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$FSiZ7Eg_8WWn2ZHd9yeHMs8-sNw(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$setPhishingDetectionState$31(I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$Gr4xyLeEgEieabhCGkBbucurrB4(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isEsimOnlyEnforced$57()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$Gx2B9ChEi8e-DqX1AJM2Zqy8nbE(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isAutoPowerOffEnabled$61()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$H9fs4BgCjeGJPYK7kcdUx9ACs3M(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Landroid/accounts/Account;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$verifyThinkShieldDomainControl$45(Landroid/accounts/Account;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$HCEgP9BbAcwgslCa9doINHmZEqI(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$setTimeZone$24(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$HQ3JhCUAZWrLRLlTXQASbWM1CyE(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isDndControlUserRestricted$15()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$IV4Q7O_-iGBvQ94uUQp13wPh_EQ(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)Ljava/lang/Integer;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$getAutoRotationPolicyType$63()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$JCaEY2yNALC2gMcJXqMrSGO_Erg(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$getPersonalProfileTabName$55()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$Jb5yucA6emQJnBnmJ5E7AKGH9Us(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isVibrationControlUserRestricted$14()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$LPF_3qHdFnzZ3TxwzxxO_mCDvYw(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Landroid/os/Bundle;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$setAppAutoLaunchPolicy$52(Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$Levz0lY-tdnSTQrSQABsrASA5AI(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;[Landroid/os/Bundle;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$setProtectedPackages$38([Landroid/os/Bundle;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$ODUtrHdKRYVYJJmFSc3W7-LcOpA(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Landroid/os/Bundle;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$setSoundAndVibration$12(Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$OFpdvXCc_z_1efV-JPdNdgsdx1A(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$setDumpsysState$17(Z)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$OY3K5WowsrMX_4UKzOFpWtuTGGg(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isWorkProfileTabNameEnforced$54()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$OmexJz2lk2hbUFH9pjOrPsP9vsg(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$getLongPressPowerKeyCustomAction$7()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$Q2JaTg6BZl7PJTZG8Cjme5I9xh0(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$setEmergencyDialerDisabled$2(Z)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$QIddUkB6Xq8EpqmX1SQ28L8FVFY(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isPhishingDetectionEnforced$32()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$QOu7j54SXyQfMbNqrt2H9u7AmAQ(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$getWorkProfileTabName$56()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$Qq8R2YSTqCWC77NG7ZKPCLdBUIo(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isSimCardsRestrictionEnabled$41()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$So1Dq9te_RmhY2GhRhyMuI1lqI0(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isAutoRotationPolicyEnforced$62()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$SptC4WE2PlStUWiRZJQMghCVITA(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$disallowQuickSettingsOnLockScreen$20(Z)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$SxWWsc1M1bbr7OQRvWvU526LQFk(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;I)Ljava/lang/Integer;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$getChargingControl$28(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$Ts1NKywvNM5uU62ALgSkGURfoMQ(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;[Landroid/os/Bundle;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$disableMacAddressRandomization$33([Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$TvEPFBiO8jDgNWs_6apP1PtJAgM(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isDisplayAlwaysOnWhileChargingPolicyEnabled$66()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$UWFMBBhL9Lb_rnkGDzs46U6VSTM(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$removePreloadedPackage$37(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$V4c56A0xj7d3AQfYLSvV42xPYsw(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Landroid/os/Bundle;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$setBrightnessState$8(Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$VIDk4pOe3TxAFYbEILLXNoEOPuw(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Landroid/net/Uri;I)Ljava/lang/Integer;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$setWallpaperByCustomization$30(Landroid/net/Uri;I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$VsoTXqS_Dk2yi3kyHRYZjfE6AcQ(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isBrightnessUserRestricted$9()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$WCZ1H0OLMjP-zYid10ZSnnWL4qA(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isMacAddressRandomizationDisabledForNetwork$34(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$WYC2RzQoEFnZysF5z4YdhBJlbSQ(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$putSettingsString$36(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$WcdzWPT1NpXX1wtDzpllUgvkOu8(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Landroid/os/Bundle;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$setBookmarks$72(Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$XRPezYGGGGhi1Tv1F8dup1HOncw(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;[Landroid/os/Bundle;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$manageApps$39([Landroid/os/Bundle;I)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$XhJPOARWb0zMEVOQ5-IAuBpxUxI(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)Ljava/lang/Integer;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$getBrightnessPriority$10()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$YJjsaBQobprdns4pssWXKSWkInI(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$setSoftwareUpdatePreventionForAsc$6(Z)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$Y_tXvcvg3_cI9CPdt8Qg7QWaEBU(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)Ljava/lang/Integer;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$getBrightnessLevel$11()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$ZNq3UJOoAQA43IyJgp2PW2OC6KI(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;IILjava/lang/String;I)Ljava/lang/Boolean;
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isPermissionStateLockedForPackage$64(IILjava/lang/String;I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$_F_RlXXKTa-1AleOXKNbVvKa4Mw(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$disallowRecentApps$74(Z)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$_snBYogi_VDb8HLpdzrsyrKRr8w(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isEmergencyDialerDisabled$3()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$h0KlmlfB3r3FVDxZTvm2lY7lRnk(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Ljava/lang/String;I)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isUserDisallowedToClearData$49(Ljava/lang/String;I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$hqKog-02YU9JEzUGqh5jrjLPMlc(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Ljava/util/List;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$enforceLicense$1(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$k0V8xoRvSow4P5U_H5E5Q1X1k5M(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Landroid/os/Bundle;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$disallowClearDataForPackages$48(Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$nTaCOOJtyi59dCuCbiTT8j84Cvg(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$disableSimCards$40(Z)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$na7T9Y-Xg2Y7gXtNGnn8xcfKeIs(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isEsimOneProfileEnforced$65()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$nri_GRSMRAG7rUZTH69d_qBcdZg(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isUserDisallowedToChangeLockScreen$19()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$pBMRNZ-kFSBD0sUY7j1g3acGs-Y(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$setChargingControl$27(II)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$r4R2mIXDprVEAVEkeGVHjSrlsPg(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;[Landroid/os/Bundle;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$setContactsByCustomization$68([Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$rwox4BVvhxkFV59WUwDQoIjsVpk(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$disallowLockScreenCustomization$18(Z)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$sMOSrA7Ywg_rke96PshPt3gTkUk(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$enroll$0(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$skUMfgeDlDli-3JzfzC_E0rvIp4(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$setDisableWifiQRCodeSharing$42(Z)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$tMAY0OLUM-uBxMhVzaOkUhIX5BI(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$getSettingsString$35(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$tjq7c6gJ0Q8ytLk0kdeKsW6FAMk(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isPersonalProfileTabNameEnforced$53()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$uCjtgYqG9i3AUz7KueIFfqL6qRU(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;ILjava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$setDomainAccountsControl$44(ILjava/util/List;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$ua6wbOyQoXCZEHh24zP004pJ02M(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;[Landroid/os/Bundle;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$addFoldersToAppTray$76([Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$vQnz-rp4-l8a3R84751HiLWHhSM(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Ljava/lang/String;I)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$isUserDisallowedToClearCache$51(Ljava/lang/String;I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$x9_BjJ1gB4s7Fkzndqz9Fd82bDI(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Landroid/content/Intent;)Landroid/content/Intent;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$getInterceptionIntentIfHasRestriction$73(Landroid/content/Intent;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$xPQIuQ_NYhxEnUnWgpi5Vb4kpIs(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$shutdown$59()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$yUcF0VjNiyu_I9fpSXDcWFBMo6A(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$setPlayAllSoundsOnSpeakerState$69(Z)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$yriKOQeOcATFIzfmycFf1JxEYIA(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->lambda$setLockScreenCustomization$22(II)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 35
    invoke-static {}, Lcom/motorola/internal/enterprise/utils/DeviceAndBuildInformation;->isDebuggable()Z

    move-result v0

    sput-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    .line 36
    const-class v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor whitelist <init>(Landroid/content/Context;Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V
    .registers 4

    .line 214
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 212
    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    iput-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mToken:Landroid/os/IBinder;

    .line 215
    iput-object p1, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 216
    iput-object p2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    if-nez p2, :cond_17

    .line 218
    sget-object p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    const-string p1, "MotoDevicePolicyMangerService is null"

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_17
    return-void
.end method

.method private synthetic blacklist lambda$addFoldersToAppTray$76([Landroid/os/Bundle;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3298
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->addFoldersToAppTray([Landroid/os/Bundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$canStopService$47(Landroid/content/pm/ApplicationInfo;I)Ljava/lang/Boolean;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2920
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->canStopService(Landroid/content/pm/ApplicationInfo;I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$disableMacAddressRandomization$33([Landroid/os/Bundle;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2805
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->disableMacAddressRandomization([Landroid/os/Bundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$disableSimCards$40(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2854
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->disableSimCards(Z)V

    return-void
.end method

.method private synthetic blacklist lambda$disallowClearCacheForPackages$50(Landroid/os/Bundle;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2950
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->disallowClearCacheForPackages(Landroid/os/Bundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$disallowClearDataForPackages$48(Landroid/os/Bundle;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2931
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->disallowClearDataForPackages(Landroid/os/Bundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$disallowLockScreenCustomization$18(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2672
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->disallowLockScreenCustomization(Z)V

    return-void
.end method

.method private synthetic blacklist lambda$disallowQuickSettingsOnLockScreen$20(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2694
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->disallowQuickSettingsOnLockScreen(Z)V

    return-void
.end method

.method private synthetic blacklist lambda$disallowRecentApps$74(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3273
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->disallowRecentApps(Z)V

    return-void
.end method

.method private synthetic blacklist lambda$enforceLicense$1(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 366
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->enforceLicense(Ljava/util/List;)V

    return-void
.end method

.method private synthetic blacklist lambda$enroll$0(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 349
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->enroll(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic blacklist lambda$getAutoRotationPolicyType$63()Ljava/lang/Integer;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3104
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getAutoRotationPolicyType()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getBrightnessLevel$11()Ljava/lang/Integer;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2585
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getBrightnessLevel()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getBrightnessPriority$10()Ljava/lang/Integer;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2573
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getBrightnessPriority()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getChargingControl$28(I)Ljava/lang/Integer;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2767
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getChargingControl(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getInterceptionIntentIfHasRestriction$73(Landroid/content/Intent;)Landroid/content/Intent;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3263
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getInterceptionIntentIfHasRestriction(Landroid/content/Intent;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getLockScreenFeatureCustomizationStatus$23(I)Ljava/lang/Integer;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2723
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getLockScreenFeatureCustomizationStatus(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getLongPressPowerKeyCustomAction$7()Ljava/lang/String;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1525
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getLongPressPowerKeyCustomAction()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getPersonalProfileTabName$55()Ljava/lang/String;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2998
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getPersonalProfileTabName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getSettingsString$35(Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2815
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getSettingsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$getWorkProfileTabName$56()Ljava/lang/String;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3008
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getWorkProfileTabName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isAutoPowerOffEnabled$61()Ljava/lang/Boolean;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3056
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isAutoPowerOffEnabled()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isAutoRotationPolicyEnforced$62()Ljava/lang/Boolean;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3091
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isAutoRotationPolicyEnforced()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isBrightnessUserRestricted$9()Ljava/lang/Boolean;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2561
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isBrightnessUserRestricted()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isDisableWifiQRCodeSharingEnforced$43()Ljava/lang/Boolean;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2874
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isDisableWifiQRCodeSharingEnforced()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isDisallowedQuickSettingsOnLockScreen$21()Ljava/lang/Boolean;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2705
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isDisallowedQuickSettingsOnLockScreen()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isDisplayAlwaysOnWhileChargingPolicyEnabled$66()Ljava/lang/Boolean;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3139
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isDisplayAlwaysOnWhileChargingPolicyEnabled()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isDndControlUserRestricted$15()Ljava/lang/Boolean;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2641
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isDndControlUserRestricted()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isEmergencyDialerDisabled$3()Ljava/lang/Boolean;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 496
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isEmergencyDialerDisabled()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isEsimOneProfileEnforced$65()Ljava/lang/Boolean;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3129
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isEsimOneProfileEnforced()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isEsimOnlyEnforced$57()Ljava/lang/Boolean;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3018
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isEsimOnlyEnforced()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isEsimOnlyRestrictionEnabledForSlot$58(I)Ljava/lang/Boolean;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3028
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isEsimOnlyRestrictionEnabledForSlot(I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isFdrOnCopePolicyEnabled$26()Ljava/lang/Boolean;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2749
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isFdrOnCopePolicyEnabled()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isMacAddressRandomizationDisabledForNetwork$34(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2810
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isMacAddressRandomizationDisabledForNetwork(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isPermissionStateLockedForPackage$64(IILjava/lang/String;I)Ljava/lang/Boolean;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3121
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2, p3, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isPermissionStateLockedForPackage(IILjava/lang/String;I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isPersonalProfileTabNameEnforced$53()Ljava/lang/Boolean;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2978
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isPersonalProfileTabNameEnforced()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isPhishingDetectionEnforced$32()Ljava/lang/Boolean;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2800
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isPhishingDetectionEnforced()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isSafeModeDisabled$5()Ljava/lang/Boolean;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 510
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isSafeModeDisabled()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isSimCardsRestrictionEnabled$41()Ljava/lang/Boolean;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2864
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isSimCardsRestrictionEnabled()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isSimDisableForSlot$70(I)Ljava/lang/Boolean;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3225
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isSimDisableForSlot(I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isSoundControlUserRestricted$13()Ljava/lang/Boolean;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2622
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isSoundControlUserRestricted()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isSubscriptionLockedByEnterprise$71(I)Ljava/lang/Boolean;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3234
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isSubscriptionLockedByEnterprise(I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isUnderCallAndMessagePolicy$77([Ljava/lang/String;I)[Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3303
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isUnderCallAndMessagePolicy([Ljava/lang/String;I)[Z

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isUserDisallowedToChangeLockScreen$19()Ljava/lang/Boolean;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2683
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isUserDisallowedToChangeLockScreen()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isUserDisallowedToClearCache$51(Ljava/lang/String;I)Ljava/lang/Boolean;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2958
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isUserDisallowedToClearCache(Ljava/lang/String;I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isUserDisallowedToClearData$49(Ljava/lang/String;I)Ljava/lang/Boolean;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2939
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isUserDisallowedToClearData(Ljava/lang/String;I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isVibrationControlUserRestricted$14()Ljava/lang/Boolean;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2632
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isVibrationControlUserRestricted()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isWorkProfileTabNameEnforced$54()Ljava/lang/Boolean;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2988
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isWorkProfileTabNameEnforced()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$manageApps$39([Landroid/os/Bundle;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2844
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->manageApps([Landroid/os/Bundle;I)V

    return-void
.end method

.method private synthetic blacklist lambda$putSettingsString$36(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2820
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->putSettingsString(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$removePreloadedPackage$37(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2828
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->removePreloadedPackage(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$setAppAutoLaunchPolicy$52(Landroid/os/Bundle;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2968
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setAppAutoLaunchPolicy(Landroid/os/Bundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$setAutoPowerOff$60(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3046
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setAutoPowerOff(Z)V

    return-void
.end method

.method private synthetic blacklist lambda$setBookmarks$72(Landroid/os/Bundle;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3247
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setBookmarks(Landroid/os/Bundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$setBrightnessState$8(Landroid/os/Bundle;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2548
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setBrightnessState(Landroid/os/Bundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$setChargingControl$27(II)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2757
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setChargingControl(II)V

    return-void
.end method

.method private synthetic blacklist lambda$setContacts$67([Landroid/os/Bundle;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3148
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setContacts([Landroid/os/Bundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$setContactsByCustomization$68([Landroid/os/Bundle;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3158
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setContacts([Landroid/os/Bundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$setDisableWifiQRCodeSharing$42(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2869
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setDisableWifiQRCodeSharing(Z)V

    return-void
.end method

.method private synthetic blacklist lambda$setDomainAccountsControl$44(ILjava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2882
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setDomainAccountsControl(ILjava/util/List;)V

    return-void
.end method

.method private synthetic blacklist lambda$setDumpsysState$17(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2661
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setDumpsysState(Z)V

    return-void
.end method

.method private synthetic blacklist lambda$setEmergencyDialerDisabled$2(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 489
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setEmergencyDialerDisabled(Z)V

    return-void
.end method

.method private synthetic blacklist lambda$setForceStopControlPolicy$46(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2902
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setForceStopControlPolicy(Ljava/util/List;)V

    return-void
.end method

.method private synthetic blacklist lambda$setGridLayout$75(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3284
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setGridLayout(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic blacklist lambda$setLockScreenCustomization$22(II)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2713
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setLockScreenCustomization(II)V

    return-void
.end method

.method private synthetic blacklist lambda$setNavigationModePolicy$16(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2651
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setNavigationModePolicy(I)V

    return-void
.end method

.method private synthetic blacklist lambda$setPhishingDetectionState$31(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2792
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setPhishingDetectionState(I)V

    return-void
.end method

.method private synthetic blacklist lambda$setPlayAllSoundsOnSpeakerState$69(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3175
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setPlayAllSoundsOnSpeakerState(Z)V

    return-void
.end method

.method private synthetic blacklist lambda$setProtectedPackages$38([Landroid/os/Bundle;)Ljava/lang/Boolean;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2836
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setProtectedPackages([Landroid/os/Bundle;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$setSafeModeDisabled$4(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 503
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setSafeModeDisabled(Z)V

    return-void
.end method

.method private synthetic blacklist lambda$setSoftwareUpdatePreventionForAsc$6(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 624
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setSoftwareUpdatePreventionForAsc(Z)V

    return-void
.end method

.method private synthetic blacklist lambda$setSoundAndVibration$12(Landroid/os/Bundle;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2613
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setSoundAndVibration(Landroid/os/Bundle;)V

    return-void
.end method

.method private synthetic blacklist lambda$setTimeFormat$25(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2739
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setTimeFormat(I)V

    return-void
.end method

.method private synthetic blacklist lambda$setTimeZone$24(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2731
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setTimeZone(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic blacklist lambda$setWallpaper$29(Landroid/net/Uri;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2775
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setWallpaper(Landroid/net/Uri;I)V

    return-void
.end method

.method private synthetic blacklist lambda$setWallpaperByCustomization$30(Landroid/net/Uri;I)Ljava/lang/Integer;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2784
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setWallpaperByCustomization(Landroid/net/Uri;I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$shutdown$59()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3036
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->shutdown()V

    return-void
.end method

.method private synthetic blacklist lambda$verifyThinkShieldDomainControl$45(Landroid/accounts/Account;)Ljava/lang/Boolean;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2892
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->verifyThinkShieldDomainControl(Landroid/accounts/Account;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public whitelist addFoldersToAppTray([Landroid/os/Bundle;)V
    .registers 4

    .line 3297
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda34;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda34;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;[Landroid/os/Bundle;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist applySimPinLockPolicy(I)Z
    .registers 5

    .line 1049
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_31

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_31

    .line 1050
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "applySimPinLockPolicy, currentSlotId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 1051
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1050
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1056
    :cond_31
    :try_start_31
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->applySimPinLockPolicy(I)Z

    move-result p0
    :try_end_37
    .catch Landroid/os/RemoteException; {:try_start_31 .. :try_end_37} :catch_38

    return p0

    :catch_38
    move-exception p0

    .line 1058
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist canStopService(Landroid/content/pm/ApplicationInfo;I)Z
    .registers 5

    .line 2919
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1, p2}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda5;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Landroid/content/pm/ApplicationInfo;I)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist createMotoAdminSupportIntent(Ljava/lang/String;)Landroid/content/Intent;
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 660
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    if-eqz p0, :cond_f

    .line 662
    :try_start_4
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->createMotoAdminSupportIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_8} :catch_9

    return-object p0

    :catch_9
    move-exception p0

    .line 664
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0

    :cond_f
    const/4 p0, 0x0

    return-object p0
.end method

.method public whitelist disableMacAddressRandomization([Landroid/os/Bundle;)V
    .registers 4

    .line 2804
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda25;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda25;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;[Landroid/os/Bundle;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist disableSimCards(Z)V
    .registers 4

    .line 2853
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda70;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda70;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Z)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist disallowClearCacheForPackages(Landroid/os/Bundle;)V
    .registers 4

    .line 2949
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda16;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Landroid/os/Bundle;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist disallowClearDataForPackages(Landroid/os/Bundle;)V
    .registers 4

    .line 2930
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda9;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Landroid/os/Bundle;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist disallowDeviceSettingsChange(Z)V
    .registers 5

    .line 2094
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 2095
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "disallowDeviceSettingsChange by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 2096
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2095
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2100
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->disallowDeviceSettingsChange(Z)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 2102
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist disallowLockScreenCustomization(Z)V
    .registers 4

    .line 2671
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda21;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Z)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist disallowQuickSettingsOnLockScreen(Z)V
    .registers 4

    .line 2693
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda13;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Z)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist disallowRecentApps(Z)V
    .registers 4

    .line 3273
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda23;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Z)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist doEnterpriseDoublePressAction()V
    .registers 3

    .line 1401
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_f

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_f

    .line 1402
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    const-string v1, "doEnterpriseDoublePressAction"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1406
    :cond_f
    :try_start_f
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->doEnterpriseDoublePressAction()V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_14} :catch_15

    return-void

    :catch_15
    move-exception p0

    .line 1408
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist doEnterpriseDoublePressRedKeyAction()V
    .registers 3

    .line 1476
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_f

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_f

    .line 1477
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    const-string v1, "doEnterpriseDoublePressRedKeyAction"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1481
    :cond_f
    :try_start_f
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->doEnterpriseDoublePressRedKeyAction()V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_14} :catch_15

    return-void

    :catch_15
    move-exception p0

    .line 1483
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist doEnterpriseLongPressAction()V
    .registers 3

    .line 1416
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_f

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_f

    .line 1417
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    const-string v1, "doEnterpriseLongPressAction"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1421
    :cond_f
    :try_start_f
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->doEnterpriseLongPressAction()V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_14} :catch_15

    return-void

    :catch_15
    move-exception p0

    .line 1423
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist doEnterpriseLongPressRedKeyAction()V
    .registers 3

    .line 1461
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_f

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_f

    .line 1462
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    const-string v1, "doEnterpriseLongPressRedKeyAction"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1466
    :cond_f
    :try_start_f
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->doEnterpriseLongPressRedKeyAction()V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_14} :catch_15

    return-void

    :catch_15
    move-exception p0

    .line 1468
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist doEnterpriseSideKeyAction()V
    .registers 3

    .line 1431
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_f

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_f

    .line 1432
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    const-string v1, "doEnterpriseSideKeyAction"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1436
    :cond_f
    :try_start_f
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->doEnterpriseSideKeyAction()V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_14} :catch_15

    return-void

    :catch_15
    move-exception p0

    .line 1438
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist doEnterpriseSinglePressRedKeyAction()V
    .registers 3

    .line 1446
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_f

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_f

    .line 1447
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    const-string v1, "doEnterpriseSinglePressRedKeyAction"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1451
    :cond_f
    :try_start_f
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->doEnterpriseSinglePressRedKeyAction()V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_14} :catch_15

    return-void

    :catch_15
    move-exception p0

    .line 1453
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist enforceLicense(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 364
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda33;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda33;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Ljava/util/List;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist enroll(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 347
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda3;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist getAutoRotationPolicyType()I
    .registers 3

    .line 3104
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda44;

    invoke-direct {v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda44;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public whitelist getBlockedBtProfiles()[I
    .registers 4

    .line 1263
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1264
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getBlockedBtProfiles by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 1265
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1264
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1269
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getBlockedBtProfiles()[I

    move-result-object p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return-object p0

    :catch_30
    move-exception p0

    .line 1271
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getBrightnessLevel()I
    .registers 3

    .line 2583
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda69;

    invoke-direct {v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda69;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public whitelist getBrightnessPriority()I
    .registers 3

    .line 2571
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda20;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public whitelist getChargingControl(I)I
    .registers 4

    .line 2766
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda72;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda72;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;I)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public whitelist getCustomShutdownLogoFilePath()Ljava/lang/String;
    .registers 4

    .line 1382
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1383
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getCustomShutdownLogoFilePath by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1389
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getCustomShutdownLogoFilePath()Ljava/lang/String;

    move-result-object p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return-object p0

    :catch_30
    move-exception p0

    .line 1391
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getFDRPreventionState()Z
    .registers 4

    .line 378
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 379
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getFDRPreventionState by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 380
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 379
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 385
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getFDRPreventionState()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 387
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getFOTAPreventionState()Z
    .registers 4

    .line 557
    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    .line 558
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getFOTAPreventionState() by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 559
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 558
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 565
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getFOTAPreventionState()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 567
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getGlobalProxyType()I
    .registers 3

    .line 2198
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_f

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_f

    .line 2199
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    const-string v1, "getGlobalProxyType"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2203
    :cond_f
    :try_start_f
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getGlobalProxyType()I

    move-result p0
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_15} :catch_16

    return p0

    :catch_16
    move-exception p0

    .line 2205
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getInterceptionIntentIfHasRestriction(Landroid/content/Intent;)Landroid/content/Intent;
    .registers 4

    .line 3262
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda22;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda22;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Landroid/content/Intent;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Intent;

    return-object p0
.end method

.method public whitelist getLockScreenFeatureCustomizationStatus(I)I
    .registers 4

    .line 2722
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda30;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda30;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;I)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public whitelist getLongPressPowerKeyCustomAction()Ljava/lang/String;
    .registers 3

    .line 1524
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda8;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getMajor()J
    .registers 4

    .line 248
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 249
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getMajor by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 250
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 249
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getMajor()J

    move-result-wide v0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return-wide v0

    :catch_30
    move-exception p0

    .line 256
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getMinor()J
    .registers 4

    .line 267
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 268
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getMinor by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 269
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 268
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 273
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getMinor()J

    move-result-wide v0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return-wide v0

    :catch_30
    move-exception p0

    .line 275
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getNFCState()I
    .registers 4

    .line 422
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 423
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getNFCState by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 424
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 423
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 429
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getNFCState()I

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 431
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getNonBatteryOptimizedAppList()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 528
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 529
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getNonBatteryOptimizedAppList by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 530
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 529
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 535
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getNonBatteryOptimizedAppList()Ljava/util/List;

    move-result-object p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return-object p0

    :catch_30
    move-exception p0

    .line 537
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getPersonalProfileTabName()Ljava/lang/String;
    .registers 3

    .line 2997
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda6;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getProvisioningType()I
    .registers 4

    .line 312
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 313
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getProvisioningType by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 314
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 313
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 319
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getProvisioningType()I

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 321
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getQuickSettingsTilesListToBeHidden()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2013
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 2014
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getQuickSettingsTilesListToBeHidden by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 2015
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2014
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2020
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getQuickSettingsTilesListToBeHidden()Ljava/util/List;

    move-result-object p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return-object p0

    :catch_30
    move-exception p0

    .line 2022
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getQuickSettingsTilesListToBeShown()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2033
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 2034
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getQuickSettingsTilesListToBeShown by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 2035
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2034
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2040
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getQuickSettingsTilesListToBeShown()Ljava/util/List;

    move-result-object p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return-object p0

    :catch_30
    move-exception p0

    .line 2042
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getReadyForScreenTimeout()I
    .registers 4

    .line 776
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 777
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getReadyForScreenTimeout by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 778
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 777
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 783
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getReadyForScreenTimeout()I

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 785
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getRestriction(I)Z
    .registers 5

    .line 822
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_31

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_31

    .line 823
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getRestriction("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ") by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 824
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 823
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 829
    :cond_31
    :try_start_31
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getRestriction(I)Z

    move-result p0
    :try_end_37
    .catch Landroid/os/RemoteException; {:try_start_31 .. :try_end_37} :catch_38

    return p0

    :catch_38
    move-exception p0

    .line 831
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getRevision()J
    .registers 4

    .line 286
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 287
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getRevision by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 288
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 287
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 292
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getRevision()J

    move-result-wide v0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return-wide v0

    :catch_30
    move-exception p0

    .line 294
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getSettingsString(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 2814
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist getThinkshieldMobileVersion()Ljava/lang/String;
    .registers 4

    .line 299
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 300
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getThinkshieldMobileVersion by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 301
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 300
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 305
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getThinkshieldMobileVersion()Ljava/lang/String;

    move-result-object p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return-object p0

    :catch_30
    move-exception p0

    .line 307
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getVersion()J
    .registers 4

    .line 229
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 230
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getVersion by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 231
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 230
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getVersion()J

    move-result-wide v0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return-wide v0

    :catch_30
    move-exception p0

    .line 237
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getWorkProfileTabName()Ljava/lang/String;
    .registers 3

    .line 3007
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda10;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public whitelist hasUserRestriction(Ljava/lang/String;)Z
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 679
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    if-eqz p0, :cond_f

    .line 681
    :try_start_4
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->hasUserRestriction(Ljava/lang/String;)Z

    move-result p0
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_8} :catch_9

    return p0

    :catch_9
    move-exception p0

    .line 683
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0

    :cond_f
    const/4 p0, 0x0

    return p0
.end method

.method public whitelist injectKeyEvent(II)Z
    .registers 6

    .line 902
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 903
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "injectKeyEvent by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 904
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 903
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 909
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->injectKeyEvent(II)Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 911
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist injectKeyInput(Landroid/view/KeyEvent;)Z
    .registers 5

    .line 918
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 919
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "injectKeyInput by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 920
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 919
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 925
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->injectKeyInput(Landroid/view/KeyEvent;)Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 927
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist injectKeyMotion(Landroid/view/MotionEvent;)Z
    .registers 5

    .line 934
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 935
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "injectKeyMotion by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 936
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 935
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 941
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->injectKeyMotion(Landroid/view/MotionEvent;)Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 943
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isAirplaneModeDisallowed()Z
    .registers 4

    .line 2255
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 2256
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isAirplaneModeDisallowed by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 2257
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2256
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2262
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isAirplaneModeDisallowed()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 2264
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isAllFilesAccessPolicyEnabledForComponent(Ljava/lang/String;I)Z
    .registers 6

    .line 1967
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_1e

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_1e

    .line 1968
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isAllFilesAccessPolicyEnabledForComponent -> component name to check:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1973
    :cond_1e
    :try_start_1e
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isAllFilesAccessPolicyEnabledForComponent(Ljava/lang/String;I)Z

    move-result p0
    :try_end_24
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_24} :catch_25

    return p0

    :catch_25
    move-exception p0

    .line 1975
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isApnPolicyEnforced()Z
    .registers 1

    .line 1371
    :try_start_0
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isApnPolicyEnforced()Z

    move-result p0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return p0

    :catch_7
    move-exception p0

    .line 1373
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isAutoBootOnChargeEnforced()Z
    .registers 4

    .line 3072
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 3073
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isAutoBootOnChargeEnforced by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 3074
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3073
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3079
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isAutoBootOnChargeEnforced()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 3081
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isAutoPowerOffEnabled()Z
    .registers 3

    .line 3055
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda76;

    invoke-direct {v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda76;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isAutoRotationPolicyEnforced()Z
    .registers 3

    .line 3091
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda4;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isBatterySaverDisallowed()Z
    .registers 4

    .line 1706
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1707
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isBatterySaverDisallowed by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 1708
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1707
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1713
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isBatterySaverDisallowed()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 1715
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isBrightnessUserRestricted()Z
    .registers 3

    .line 2559
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda31;

    invoke-direct {v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda31;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isDeviceAdminPolicyEnabled()Z
    .registers 4

    .line 1746
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1747
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isDeviceAdminPolicyEnabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 1748
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1747
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1753
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isDeviceAdminPolicyEnabled()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 1755
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isDeviceAdminPolicyEnabledForComponent(Ljava/lang/String;I)Z
    .registers 6

    .line 1771
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_1e

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_1e

    .line 1772
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isDeviceAdminPolicyEnabledForComponent -> component name to check:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1777
    :cond_1e
    :try_start_1e
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isDeviceAdminPolicyEnabledForComponent(Ljava/lang/String;I)Z

    move-result p0
    :try_end_24
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_24} :catch_25

    return p0

    :catch_25
    move-exception p0

    .line 1779
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isDeviceSettingsChangeDisabled()Z
    .registers 4

    .line 2111
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 2112
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isDeviceSettingsChangeDisabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 2113
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2112
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2118
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isDeviceSettingsChangeDisabled()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 2120
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isDisableWifiQRCodeSharingEnforced()Z
    .registers 3

    .line 2873
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda55;

    invoke-direct {v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda55;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isDisallowedQuickSettingsOnLockScreen()Z
    .registers 3

    .line 2704
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda67;

    invoke-direct {v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda67;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isDisplayAlwaysOnWhileChargingPolicyEnabled()Z
    .registers 3

    .line 3138
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda11;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isDisplayOverTheOtherAppsPolicyEnabled()Z
    .registers 4

    .line 1810
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1811
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isDisplayOverTheOtherAppsPolicyEnabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 1812
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1811
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1817
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isDisplayOverTheOtherAppsPolicyEnabled()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 1819
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isDisplayOverTheOtherAppsPolicyEnabledForComponent(Ljava/lang/String;I)Z
    .registers 6

    .line 1835
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_1e

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_1e

    .line 1836
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isDisplayOverTheOtherAppsPolicyEnabledForComponent -> component name to check:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1841
    :cond_1e
    :try_start_1e
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isDisplayOverTheOtherAppsPolicyEnabledForComponent(Ljava/lang/String;I)Z

    move-result p0
    :try_end_24
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_24} :catch_25

    return p0

    :catch_25
    move-exception p0

    .line 1843
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isDndControlUserRestricted()Z
    .registers 3

    .line 2641
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda50;

    invoke-direct {v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda50;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isEmergencyDialerDisabled()Z
    .registers 3

    .line 494
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda38;

    invoke-direct {v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda38;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isEsimOneProfileEnforced()Z
    .registers 3

    .line 3129
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda65;

    invoke-direct {v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda65;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isEsimOnlyEnforced()Z
    .registers 3

    .line 3017
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda45;

    invoke-direct {v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda45;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isEsimOnlyRestrictionEnabledForSlot(I)Z
    .registers 4

    .line 3027
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda57;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda57;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;I)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isFdrOnCopePolicyEnabled()Z
    .registers 3

    .line 2748
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda39;

    invoke-direct {v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda39;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isFotaAutoUpdateOverAnyDataNetworkEnabled()Z
    .registers 4

    .line 587
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 588
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isFotaAutoUpdateOverAnyDataNetworkEnabled() by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 589
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 588
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 595
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isFotaAutoUpdateOverAnyDataNetworkEnabled()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 597
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isHotspotSecurityPolicyEnabled()Z
    .registers 4

    .line 2485
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 2486
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isHotspotSecurityPolicyEnabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 2487
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2486
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2492
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isHotspotSecurityPolicyEnabled()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 2494
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isMacAddressRandomizationDisabledForNetwork(Ljava/lang/String;)Z
    .registers 4

    .line 2809
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda74;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda74;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isMobileDataAlwaysOffEnabled()Z
    .registers 4

    .line 1628
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1629
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isMobileDataAlwaysOffEnabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 1630
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1629
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1635
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isMobileDataAlwaysOffEnabled()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 1637
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isMobileDataAlwaysOnEnabled()Z
    .registers 4

    .line 1608
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1609
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isMobileDataAlwaysOnEnabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 1610
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1609
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1615
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isMobileDataAlwaysOnEnabled()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 1617
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isMobileDataRestrictionEnabled()Z
    .registers 4

    .line 1568
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1569
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isMobileDataRestrictionEnabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 1570
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1569
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1575
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isMobileDataRestrictionEnabled()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 1577
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isMobileDataSecurityPolicyEnabled()Z
    .registers 4

    .line 2407
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 2408
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isMobileDataSecurityPolicyEnabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 2409
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2408
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2414
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isMobileDataSecurityPolicyEnabled()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 2416
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isModifySystemSettingsPolicyEnabledForComponent(Ljava/lang/String;I)Z
    .registers 6

    .line 1879
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_1e

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_1e

    .line 1880
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isModifySystemSettingsPolicyEnabledForComponent -> component name to check:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1885
    :cond_1e
    :try_start_1e
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isModifySystemSettingsPolicyEnabledForComponent(Ljava/lang/String;I)Z

    move-result p0
    :try_end_24
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_24} :catch_25

    return p0

    :catch_25
    move-exception p0

    .line 1887
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isOtaUpdateDisabled()Z
    .registers 4

    .line 873
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 874
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isOtaUpdateDisabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 875
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 874
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 880
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isOtaUpdateDisabled()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 882
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isPermissionStateLockedForPackage(IILjava/lang/String;I)Z
    .registers 13

    .line 3120
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v7, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda41;

    move-object v1, v7

    move-object v2, p0

    move v3, p1

    move v4, p2

    move-object v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda41;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;IILjava/lang/String;I)V

    invoke-static {v0, v7}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isPersonalProfileTabNameEnforced()Z
    .registers 3

    .line 2977
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda19;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isPhishingDetectionEnforced()Z
    .registers 3

    .line 2799
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda63;

    invoke-direct {v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda63;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isPinScramblePolicyEnabled()Z
    .registers 4

    .line 2293
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 2294
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isPinScramblePolicyEnabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 2295
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2294
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2300
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isPinScramblePolicyEnabled()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 2302
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isPlayAllSoundsOnSpeakerEnforced()Z
    .registers 4

    .line 3184
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 3185
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isPlayAllSoundsOnSpeakerEnforced by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 3186
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3185
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3191
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isPlayAllSoundsOnSpeakerEnforced()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 3193
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isPowerOffDisabled()Z
    .registers 4

    .line 471
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 472
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isPowerOffDisabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 473
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 472
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 478
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isPowerOffDisabled()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 480
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isProtectedLockScreenPolicyEnabled()Z
    .registers 4

    .line 2332
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 2333
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isProtectedLockScreenPolicyEnabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 2334
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2333
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2339
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isProtectedLockScreenPolicyEnabled()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 2341
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isProtectedPackage(Ljava/lang/String;I)Z
    .registers 6

    .line 2219
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_23

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_23

    .line 2220
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isProtectedPackage by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2226
    :cond_23
    :try_start_23
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isProtectedPackage(Ljava/lang/String;I)Z

    move-result p0
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_29} :catch_2a

    return p0

    :catch_2a
    move-exception p0

    .line 2228
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isQuickSettingsAllowUserEditEnabled()Z
    .registers 4

    .line 2073
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 2074
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isQuickSettingsAllowUserEditEnabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 2075
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2074
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2080
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isQuickSettingsAllowUserEditEnabled()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 2082
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isQuickSettingsTilesPolicyEnabled()Z
    .registers 4

    .line 2053
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 2054
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isQuickSettingsTilesPolicyEnabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 2055
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2054
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2060
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isQuickSettingsTilesPolicyEnabled()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 2062
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isRedKeyDisabled()Z
    .registers 4

    .line 2369
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 2370
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isRedKeyDisabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 2371
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2370
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2376
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isRedKeyDisabled()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 2378
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isSafeModeDisabled()Z
    .registers 3

    .line 508
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda28;

    invoke-direct {v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda28;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isSimCardsRestrictionEnabled()Z
    .registers 3

    .line 2863
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda15;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isSimDisableForSlot(I)Z
    .registers 4

    .line 3225
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda61;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda61;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;I)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isSoundControlUserRestricted()Z
    .registers 3

    .line 2622
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda40;

    invoke-direct {v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda40;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isSubscriptionLockedByEnterprise(I)Z
    .registers 4

    .line 3234
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda43;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda43;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;I)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isUnderCallAndMessagePolicy([Ljava/lang/String;I)[Z
    .registers 5

    .line 3302
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda64;

    invoke-direct {v1, p0, p1, p2}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda64;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;[Ljava/lang/String;I)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Z

    return-object p0
.end method

.method public whitelist isUnderSingleSimSlotPolicy()Z
    .registers 4

    .line 1160
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1161
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isUnderSingleSimSlotPolicy by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 1162
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1161
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1167
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isUnderSingleSimSlotPolicy()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 1169
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isUnderSingleSimSlotPolicyForSlot(I)Z
    .registers 5

    .line 1180
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_31

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_31

    .line 1181
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isUnderSingleSimSlotPolicyForSlot, currentSlotId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 1182
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1181
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1187
    :cond_31
    :try_start_31
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    .line 1188
    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isUnderSingleSimSlotPolicyForSlot(I)Z

    move-result p0
    :try_end_37
    .catch Landroid/os/RemoteException; {:try_start_31 .. :try_end_37} :catch_38

    return p0

    :catch_38
    move-exception p0

    .line 1190
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isUnsecureNetworksAllowed()Z
    .registers 4

    .line 743
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 744
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isUnsecureNetworksAllowed by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 745
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 744
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 750
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isUnsecureNetworksAllowed()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 752
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isUsageAccessPolicyEnabledForComponent(Ljava/lang/String;I)Z
    .registers 6

    .line 1923
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_1e

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_1e

    .line 1924
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isUsageAccessPolicyEnabledForComponent -> component name to check:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1929
    :cond_1e
    :try_start_1e
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isUsageAccessPolicyEnabledForComponent(Ljava/lang/String;I)Z

    move-result p0
    :try_end_24
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_24} :catch_25

    return p0

    :catch_25
    move-exception p0

    .line 1931
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isUserDisallowedToChangeLockScreen()Z
    .registers 3

    .line 2682
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isUserDisallowedToClearCache(Ljava/lang/String;I)Z
    .registers 5

    .line 2957
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0, p1, p2}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda14;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Ljava/lang/String;I)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isUserDisallowedToClearData(Ljava/lang/String;I)Z
    .registers 5

    .line 2938
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda53;

    invoke-direct {v1, p0, p1, p2}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda53;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Ljava/lang/String;I)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isVibrationControlUserRestricted()Z
    .registers 3

    .line 2631
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda77;

    invoke-direct {v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda77;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist isWifiAlwaysOffEnabled()Z
    .registers 4

    .line 1668
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1669
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isWifiAlwaysOffEnabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 1670
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1669
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1675
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isWifiAlwaysOffEnabled()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 1677
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isWifiAlwaysOnEnabled()Z
    .registers 4

    .line 1648
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1649
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isWifiAlwaysOnEnabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 1650
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1649
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1655
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isWifiAlwaysOnEnabled()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 1657
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isWifiBlocklistPolicyEnabled()Z
    .registers 4

    .line 2525
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 2526
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isWifiBlocklistPolicyEnabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 2527
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2526
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2532
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isWifiBlocklistPolicyEnabled()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 2534
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isWifiRestrictionEnabled()Z
    .registers 4

    .line 1588
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1589
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isWifiRestrictionEnabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 1590
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1589
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1595
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isWifiRestrictionEnabled()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 1597
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isWifiSecurityPolicyEnabled()Z
    .registers 4

    .line 2446
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 2447
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isWifiSecurityPolicyEnabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 2448
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2447
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2453
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->isWifiSecurityPolicyEnabled()Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 2455
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isWorkProfileTabNameEnforced()Z
    .registers 3

    .line 2987
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda75;

    invoke-direct {v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda75;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist manageApps([Landroid/os/Bundle;I)V
    .registers 5

    .line 2843
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda60;

    invoke-direct {v1, p0, p1, p2}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda60;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;[Landroid/os/Bundle;I)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist putSettingsString(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 2819
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda49;

    invoke-direct {v1, p0, p1, p2}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda49;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist remoteControlServiceBindCheck(Ljava/lang/String;)Z
    .registers 5

    .line 950
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 951
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "remoteControlServiceBindCheck by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 952
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 951
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 957
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->remoteControlServiceBindCheck(Ljava/lang/String;)Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 959
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist removePreloadedPackage(Ljava/lang/String;)Z
    .registers 4

    .line 2827
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda42;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda42;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist removeShortcuts([Landroid/os/Bundle;)V
    .registers 5

    .line 1116
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1117
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "removeShortcuts by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 1118
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1117
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1122
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->removeShortcuts([Landroid/os/Bundle;)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 1124
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setAllFilesAccess([Landroid/os/Bundle;)V
    .registers 5

    .line 1945
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1946
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setAllFilesAccess by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 1947
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1946
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1950
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setAllFilesAccess([Landroid/os/Bundle;)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 1952
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setApnPolicyEnforced(Z)V
    .registers 2

    .line 1358
    :try_start_0
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setApnPolicyEnforced(Z)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 1360
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setApnRestrictions([Landroid/os/Bundle;)V
    .registers 2

    .line 1327
    :try_start_0
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setApnRestrictions([Landroid/os/Bundle;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 1329
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setAppAutoLaunchPolicy(Landroid/os/Bundle;)V
    .registers 4

    .line 2967
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda48;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda48;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Landroid/os/Bundle;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setAutoBootOnCharge(Z)V
    .registers 5

    .line 3060
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 3061
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setAutoBootOnCharge by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 3062
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3061
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3065
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setAutoBootOnCharge(Z)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 3067
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setAutoPowerOff(Z)V
    .registers 4

    .line 3045
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda35;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda35;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Z)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setBlockedBtProfiles([I)V
    .registers 5

    .line 1205
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1206
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setBlockedBtProfiles by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 1207
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1206
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1211
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setBlockedBtProfiles([I)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 1213
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setBookmarks(Landroid/os/Bundle;)V
    .registers 4

    .line 3246
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda46;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda46;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Landroid/os/Bundle;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setBrightnessState(Landroid/os/Bundle;)V
    .registers 4

    .line 2546
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda17;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Landroid/os/Bundle;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setChargingControl(II)V
    .registers 5

    .line 2756
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1, p2}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda7;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;II)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setContacts([Landroid/os/Bundle;)V
    .registers 4

    .line 3147
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda52;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda52;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;[Landroid/os/Bundle;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setContactsByCustomization([Landroid/os/Bundle;)V
    .registers 4

    .line 3157
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda58;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda58;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;[Landroid/os/Bundle;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setCustomLogo(Landroid/net/Uri;I)V
    .registers 6

    .line 1223
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1224
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setCustomLogo by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1228
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setCustomLogo(Landroid/net/Uri;I)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 1230
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setCustomLogoByCustomization(Landroid/net/Uri;I)Z
    .registers 6

    .line 1241
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1242
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setCustomLogoByCustomization by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1248
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setCustomLogoByCustomization(Landroid/net/Uri;I)Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 1250
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setDeviceAdmin([Ljava/lang/String;)V
    .registers 5

    .line 1729
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1730
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setDeviceAdmin by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 1731
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1730
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1734
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setDeviceAdmin([Ljava/lang/String;)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 1736
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setDeviceLanguage(Ljava/lang/String;)V
    .registers 7

    .line 633
    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    const-string v1, ")"

    if-eqz v0, :cond_1f

    .line 634
    sget-object v2, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "setDeviceLanguage("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 637
    :cond_1f
    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v2, :cond_44

    if-eqz v0, :cond_44

    .line 638
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setDeviceLanguage by ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 639
    invoke-virtual {v3}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 638
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 643
    :cond_44
    :try_start_44
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setDeviceLanguage(Ljava/lang/String;)V
    :try_end_49
    .catch Landroid/os/RemoteException; {:try_start_44 .. :try_end_49} :catch_4a

    return-void

    :catch_4a
    move-exception p0

    .line 645
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setDisableWifiQRCodeSharing(Z)V
    .registers 4

    .line 2868
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda62;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda62;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Z)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setDisallowAirplaneMode(Z)V
    .registers 5

    .line 2239
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 2240
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setDisallowAirplaneMode by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 2241
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2240
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2244
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setDisallowAirplaneMode(Z)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 2246
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setDisallowBatterySaver(Z)V
    .registers 5

    .line 1689
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1690
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setDisallowBatterySaver by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 1691
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1690
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1695
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setDisallowBatterySaver(Z)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 1697
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setDisallowUnsecureNetworks(Z)V
    .registers 5

    .line 722
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 723
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setDisallowUnsecureNetworks by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 724
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 723
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 728
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setDisallowUnsecureNetworks(Z)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 730
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setDisplayOverTheOtherApps(Ljava/util/List;)V
    .registers 5
    .param p1    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1793
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1794
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setDisplayOverTheOtherApps by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 1795
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1794
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1798
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setDisplayOverTheOtherApps(Ljava/util/List;)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 1800
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setDomainAccountsControl(ILjava/util/List;)V
    .registers 5
    .param p2    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 2881
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda36;

    invoke-direct {v1, p0, p1, p2}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda36;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;ILjava/util/List;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setDumpsysState(Z)V
    .registers 4

    .line 2660
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda27;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda27;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Z)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setEmergencyDialerDisabled(Z)V
    .registers 4

    .line 487
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda12;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Z)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setEnterpriseKeyRemapping(IILjava/lang/String;Ljava/lang/String;I)V
    .registers 14

    .line 1505
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_f

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_f

    .line 1506
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    const-string v1, "setEnterpriseKeyRemapping"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1510
    :cond_f
    :try_start_f
    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move v3, p1

    move v4, p2

    move-object v5, p3

    move-object v6, p4

    move v7, p5

    invoke-interface/range {v2 .. v7}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setEnterpriseKeyRemapping(IILjava/lang/String;Ljava/lang/String;I)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_19} :catch_1a

    return-void

    :catch_1a
    move-exception p0

    .line 1512
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setFDRPreventionState(Z)V
    .registers 5

    .line 403
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 404
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setFDRPreventionState by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 405
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 404
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 409
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setFDRPreventionState(Z)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 411
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setFOTAPreventionState(Z)V
    .registers 5

    .line 574
    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    .line 575
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setFOTAPreventionState by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 576
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 575
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 580
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setFOTAPreventionState(Z)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 582
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setFirewallByAppConnection(IILjava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 544
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 545
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setFirewallByAppConnection by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 549
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2, p3}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setFirewallByAppConnection(IILjava/util/List;)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 552
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setFirewallByUrl(ILjava/util/List;)V
    .registers 6
    .param p2    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 2135
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 2136
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setFirewallByUrl by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2140
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setFirewallByUrl(ILjava/util/List;)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 2142
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setFirewallByUrlByApp([Landroid/os/Bundle;)V
    .registers 5

    .line 2158
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 2159
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setFirewallByUrlByApp by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2163
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setFirewallByUrlByApp([Landroid/os/Bundle;)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 2165
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setForceStopControlPolicy(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 2901
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda32;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda32;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Ljava/util/List;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setFotaAutoUpdateOverAnyDataNetworkEnabled(Z)V
    .registers 6

    .line 604
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setFotaAutoUpdateOverAnyDataNetworkEnabled("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 606
    iget-object v1, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v1, :cond_40

    sget-boolean v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v1, :cond_40

    .line 607
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setFotaAutoUpdateOverAnyDataNetworkEnabled by ("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 608
    invoke-virtual {v3}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 607
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 612
    :cond_40
    :try_start_40
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setFotaAutoUpdateOverAnyDataNetworkEnabled(Z)V
    :try_end_45
    .catch Landroid/os/RemoteException; {:try_start_40 .. :try_end_45} :catch_46

    return-void

    :catch_46
    move-exception p0

    .line 614
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setGlobalProxy(ILjava/lang/String;ILjava/lang/String;)V
    .registers 8

    .line 2180
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 2181
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setGlobalProxy by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2184
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2, p3, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setGlobalProxy(ILjava/lang/String;ILjava/lang/String;)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 2186
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setGridLayout(Ljava/lang/String;)V
    .registers 4

    .line 3283
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda66;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda66;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setHotspotSecurityPolicy(I)V
    .registers 5

    .line 2468
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 2469
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setHotspotSecurityPolicy by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 2470
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2469
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2474
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setHotspotSecurityPolicy(I)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 2476
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setLockScreenCustomization(II)V
    .registers 5

    .line 2712
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda54;

    invoke-direct {v1, p0, p1, p2}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda54;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;II)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setLockSimByCarrier(Landroid/os/Bundle;)V
    .registers 5

    .line 3207
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 3208
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setLockSimByCarrier by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 3209
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3208
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3213
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setLockSimByCarrier(Landroid/os/Bundle;)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 3215
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setMobileDataSecurityPolicy(I)V
    .registers 5

    .line 2390
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 2391
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setMobileDataSecurityPolicy by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 2392
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2391
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2396
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setMobileDataSecurityPolicy(I)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 2398
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setMobileDataState(I)V
    .registers 5

    .line 1533
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1534
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setMobileDataState by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 1535
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1534
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1539
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setMobileDataState(I)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 1541
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setModifySystemSettings([Landroid/os/Bundle;)V
    .registers 5

    .line 1857
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1858
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setModifySystemSettings by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 1859
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1858
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1862
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setModifySystemSettings([Landroid/os/Bundle;)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 1864
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setNFCState(I)V
    .registers 5

    .line 445
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 446
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setFNFCState by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 447
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 446
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 451
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setNFCState(I)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 453
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setNavigationModePolicy(I)V
    .registers 4

    .line 2650
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda29;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda29;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;I)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setNonBatteryOptimizedAppList(Ljava/util/List;)V
    .registers 5
    .param p1    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 515
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 516
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setNonBatteryOptimizedAppList by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 517
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 516
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 521
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setNonBatteryOptimizedAppList(Ljava/util/List;)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 523
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setOtaUpdateDisabled(Z)V
    .registers 5

    .line 860
    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    .line 861
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setOtaUpdateDisabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 862
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 861
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 866
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setOtaUpdateDisabled(Z)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 868
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setPhishingDetectionState(I)V
    .registers 4

    .line 2791
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda37;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda37;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;I)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setPinScramblePolicy(I)V
    .registers 5

    .line 2276
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 2277
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setPinScramblePolicy by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 2278
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2277
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2282
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setPinScramblePolicy(I)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 2284
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setPlayAllSoundsOnSpeakerState(Z)V
    .registers 4

    .line 3174
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda26;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda26;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Z)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setPowerOffDisabled(Z)V
    .registers 5

    .line 458
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 459
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setPowerOffDisabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 460
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 459
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 464
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setPowerOffDisabled(Z)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 466
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setPreferredApn(Ljava/lang/String;I)V
    .registers 3

    .line 1345
    :try_start_0
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setPreferredApn(Ljava/lang/String;I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 1347
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setProtectedLockScreenPolicy(I)V
    .registers 5

    .line 2315
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 2316
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setProtectedLockScreenPolicy by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 2317
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2316
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2321
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setProtectedLockScreenPolicy(I)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 2323
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setProtectedPackages([Landroid/os/Bundle;)Z
    .registers 4

    .line 2835
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda47;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda47;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;[Landroid/os/Bundle;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public whitelist setQuickSettingsTilesPolicy(ZLjava/util/List;Ljava/util/List;Z)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    .line 1995
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1996
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setQuickSettingsTilesPolicy by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 1997
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1996
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2001
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2, p3, p4}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setQuickSettingsTilesPolicy(ZLjava/util/List;Ljava/util/List;Z)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 2004
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setReadyForScreenTimeout(I)V
    .registers 5

    .line 763
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 764
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setReadyForScreenTimeout by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 765
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 764
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 769
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setReadyForScreenTimeout(I)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 771
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setRedKeyDisabled(Z)V
    .registers 5

    .line 2353
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 2354
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setRedKeyDisabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 2355
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2354
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2358
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setRedKeyDisabled(Z)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 2360
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setRemoteControl(ZLjava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 889
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 890
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setRemoteControl by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 891
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 890
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 895
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2, p3}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setRemoteControl(ZLjava/lang/String;Ljava/lang/String;)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 897
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setRestriction(IZ)V
    .registers 6

    .line 799
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_39

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_39

    .line 800
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setRestriction("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ") by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 801
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 800
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 805
    :cond_39
    :try_start_39
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setRestriction(IZ)V
    :try_end_3e
    .catch Landroid/os/RemoteException; {:try_start_39 .. :try_end_3e} :catch_3f

    return-void

    :catch_3f
    move-exception p0

    .line 807
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setRestrictionState(II)V
    .registers 6

    .line 846
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_39

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_39

    .line 847
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setRestrictionState("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ") by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 848
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 847
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 852
    :cond_39
    :try_start_39
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setRestrictionState(II)V
    :try_end_3e
    .catch Landroid/os/RemoteException; {:try_start_39 .. :try_end_3e} :catch_3f

    return-void

    :catch_3f
    move-exception p0

    .line 854
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setSafeModeDisabled(Z)V
    .registers 4

    .line 501
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda18;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Z)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setShortcuts([Landroid/os/Bundle;I)V
    .registers 6

    .line 1075
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1076
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setShortcuts by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 1077
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1076
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1081
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setShortcuts([Landroid/os/Bundle;I)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 1083
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setShortcutsByCustomization([Landroid/os/Bundle;I)V
    .registers 6

    .line 1098
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1099
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setShortcutsByCustomization by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 1100
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1099
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1104
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setShortcutsByCustomization([Landroid/os/Bundle;I)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 1106
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setSimPinLock(ILjava/lang/String;Ljava/lang/String;)I
    .registers 9

    .line 988
    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    const-string v1, ")"

    if-eqz v0, :cond_2d

    .line 989
    sget-object v2, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "setSimPinLock("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 992
    :cond_2d
    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v2, :cond_52

    if-eqz v0, :cond_52

    .line 993
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setSimPinLock by ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 997
    :cond_52
    :try_start_52
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2, p3}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setSimPinLock(ILjava/lang/String;Ljava/lang/String;)I

    move-result p0
    :try_end_58
    .catch Landroid/os/RemoteException; {:try_start_52 .. :try_end_58} :catch_59

    return p0

    :catch_59
    move-exception p0

    .line 999
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setSimPinUnlock(I)I
    .registers 7

    .line 1022
    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    const-string v1, ")"

    if-eqz v0, :cond_1f

    .line 1023
    sget-object v2, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "setSimPinUnlock("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1026
    :cond_1f
    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v2, :cond_44

    if-eqz v0, :cond_44

    .line 1027
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setSimPinLock by ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1031
    :cond_44
    :try_start_44
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setSimPinUnlock(I)I

    move-result p0
    :try_end_4a
    .catch Landroid/os/RemoteException; {:try_start_44 .. :try_end_4a} :catch_4b

    return p0

    :catch_4b
    move-exception p0

    .line 1033
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setSingleSimSlot(Z)V
    .registers 6

    .line 1141
    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_1a

    .line 1142
    sget-object v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setSingleSimSlot: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1145
    :cond_1a
    iget-object v1, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v1, :cond_41

    if-eqz v0, :cond_41

    .line 1146
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setSingleSimSlot by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1149
    :cond_41
    :try_start_41
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setSingleSimSlot(Z)V
    :try_end_46
    .catch Landroid/os/RemoteException; {:try_start_41 .. :try_end_46} :catch_47

    return-void

    :catch_47
    move-exception p0

    .line 1151
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setSoftwareUpdatePreventionForAsc(Z)V
    .registers 4

    .line 624
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Z)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setSoundAndVibration(Landroid/os/Bundle;)V
    .registers 4

    .line 2613
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda68;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda68;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Landroid/os/Bundle;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setTimeFormat(I)V
    .registers 4

    .line 2738
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda56;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda56;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;I)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setTimeZone(Ljava/lang/String;)V
    .registers 4

    .line 2730
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda73;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda73;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setUsageAccess([Landroid/os/Bundle;)V
    .registers 5

    .line 1901
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1902
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setUsageAccess by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 1903
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1902
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1906
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setUsageAccess([Landroid/os/Bundle;)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 1908
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setWallpaper(Landroid/net/Uri;I)V
    .registers 5

    .line 2774
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda51;

    invoke-direct {v1, p0, p1, p2}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda51;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Landroid/net/Uri;I)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist setWallpaperByCustomization(Landroid/net/Uri;I)I
    .registers 5

    .line 2783
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda59;

    invoke-direct {v1, p0, p1, p2}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda59;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Landroid/net/Uri;I)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public whitelist setWifiBlocklistPolicy(I[Ljava/lang/String;)V
    .registers 6

    .line 2508
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 2509
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setWifiBlocklistPolicy by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 2510
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2509
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2514
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setWifiBlocklistPolicy(I[Ljava/lang/String;)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 2516
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setWifiRestrictionBySsid(ILjava/util/List;)V
    .registers 6
    .param p2    # Ljava/util/List;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 702
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 703
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setWifiRestrictionBySsid by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 704
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 703
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 708
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setWifiRestrictionBySsid(ILjava/util/List;)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 710
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setWifiSecurityPolicy(I)V
    .registers 5

    .line 2429
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 2430
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setWifiSecurityPolicy by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 2431
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2430
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2435
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setWifiSecurityPolicy(I)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 2437
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setWifiState(I)V
    .registers 5

    .line 1550
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 1551
    sget-object v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setWifiState by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    .line 1552
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1551
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1556
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->setWifiState(I)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 1558
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist shutdown()V
    .registers 3

    .line 3035
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda71;

    invoke-direct {v1, p0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda71;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public whitelist verifyThinkShieldDomainControl(Landroid/accounts/Account;)Z
    .registers 4

    .line 2891
    iget-object v0, p0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda24;

    invoke-direct {v1, p0, p1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager$$ExternalSyntheticLambda24;-><init>(Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;Landroid/accounts/Account;)V

    invoke-static {v0, v1}, Lcom/motorola/internal/enterprise/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/enterprise/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method
