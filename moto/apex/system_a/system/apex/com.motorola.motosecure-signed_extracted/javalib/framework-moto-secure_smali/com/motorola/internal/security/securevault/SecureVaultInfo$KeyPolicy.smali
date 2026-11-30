.class public interface abstract annotation Lcom/motorola/internal/security/securevault/SecureVaultInfo$KeyPolicy;
.super Ljava/lang/Object;
.source "SecureVaultInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/internal/security/securevault/SecureVaultInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "KeyPolicy"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist ALREADY_ACCESSED_APP:I = 0x1b

.field public static final whitelist BLOCK_APPS_ON_UNSECURE_NETWORKS:I = 0x7

.field public static final whitelist CREDENTIAL_RESET_ENABLED:I = 0x14

.field public static final whitelist CREDENTIAL_RESET_MIN_ATTEMPTS:I = 0x17

.field public static final whitelist CREDENTIAL_RESET_TOKEN:I = 0x15

.field public static final whitelist CREDENTIAL_RESET_TOKEN_HANDLE:I = 0x16

.field public static final whitelist CUSTOM_AI_ICON_ENABLED:I = 0x11

.field public static final whitelist CUSTOM_AI_ICON_URI:I = 0x12

.field public static final whitelist CUSTOM_ICON:I = 0x0

.field public static final whitelist CUSTOM_LABEL:I = 0x1

.field public static final whitelist FACE_ENABLED:I = 0xe

.field public static final whitelist FINGERPRINT_ENABLED:I = 0x9

.field public static final whitelist HAS_ENROLLED_FACE:I = 0xf

.field public static final whitelist HAS_EVER_MOVED_AN_APP:I = 0x13

.field public static final whitelist HAS_FACE_ID:I = 0x10

.field public static final whitelist HIDE_IN_MOTO_SECURE:I = 0xd

.field public static final whitelist IS_CREDENTIAL_RESET:I = 0x19

.field public static final whitelist LOCK_PATTERN_ENABLED:I = 0xb

.field public static final whitelist MOTO_ACCOUNT_EMAIL:I = 0x1a

.field public static final whitelist NOTIFICATION:I = 0x2

.field public static final whitelist PACKAGE_TO_MOVE:I = 0x18

.field public static final whitelist PATTERN_INVISIBLE:I = 0xa

.field public static final whitelist PROFILE_LOCK_TIMEOUT:I = 0x4

.field public static final whitelist PROFILE_SCREEN_LOCK:I = 0x3

.field public static final whitelist READY_FOR_ENABLED:I = 0x8

.field public static final whitelist SHARE_ENABLED:I = 0xc

.field public static final whitelist STEALTH_MODE_OFF:I = 0x5

.field public static final whitelist USB_FILE_TRANSFER:I = 0x6
