.class public Lcom/motorola/internal/security/securevault/SecureVaultInfo;
.super Ljava/lang/Object;
.source "SecureVaultInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/internal/security/securevault/SecureVaultInfo$FilePickerAction;,
        Lcom/motorola/internal/security/securevault/SecureVaultInfo$SecureVaultProviderFields;,
        Lcom/motorola/internal/security/securevault/SecureVaultInfo$SecureVaultProviderMethods;,
        Lcom/motorola/internal/security/securevault/SecureVaultInfo$LongCheckinPolicies;,
        Lcom/motorola/internal/security/securevault/SecureVaultInfo$CheckinPolicies;,
        Lcom/motorola/internal/security/securevault/SecureVaultInfo$KeyPolicy;,
        Lcom/motorola/internal/security/securevault/SecureVaultInfo$AppNotification;
    }
.end annotation


# static fields
.field public static final whitelist ACTION_ACCOUNT_MIGRATION_UPDATED:Ljava/lang/String; = "com.motorola.securevault.action.ACTION_ACCOUNT_MIGRATION_UPDATED"

.field public static final whitelist ACTION_PACKAGE_UPDATED:Ljava/lang/String; = "com.motorola.securevault.action.PACKAGE_UPDATED"

.field public static final whitelist ACTION_READY_FOR_UPDATED:Ljava/lang/String; = "com.motorola.securevault.action.ACTION_READY_FOR_UPDATED"

.field public static final whitelist ACTION_SECURE_VAULT_ADDED:Ljava/lang/String; = "com.motorola.securevault.action.VAULT_PROFILE_ADDED"

.field public static final whitelist ACTION_SECURE_VAULT_USB_ACTIVE:Ljava/lang/String; = "com.motorola.securevault.action.ACTION_SECURE_VAULT_USB_ACTIVE"

.field public static final whitelist CUSTOM_AI_ICON_URI:Ljava/lang/String; = "content://com.motorola.server.security.securevault.provider/customicon?customicon.png"

.field public static final whitelist EXTRA_ORIGINAL_INTENT:Ljava/lang/String; = "com.motorola.securevault.intent.extra.ORIGINAL_INTENT"

.field public static final whitelist SECURE_VAULT_LAUNCHER_CLASS_NAME:Ljava/lang/String; = "com.motorola.securevault.MainActivityLauncher"

.field public static final whitelist SECURE_VAULT_LONG_PROPERTY_NOT_SET:J = 0x0L

.field public static final whitelist SECURE_VAULT_PACKAGE_NAME:Ljava/lang/String; = "com.motorola.securevault"

.field public static final whitelist SECURE_VAULT_PROPERTY_NOT_SET:I = 0x0

.field public static final whitelist SECURE_VAULT_SHARE_ACTIVITY_NAME:Ljava/lang/String; = "com.motorola.securevault.ShareActivity"

.field public static final whitelist SECURITY_HUB_PACKAGE_NAME:Ljava/lang/String; = "com.motorola.securityhub"


# direct methods
.method public constructor whitelist <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
