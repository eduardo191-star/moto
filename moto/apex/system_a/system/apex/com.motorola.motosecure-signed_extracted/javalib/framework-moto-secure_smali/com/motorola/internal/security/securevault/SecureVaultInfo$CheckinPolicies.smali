.class public interface abstract annotation Lcom/motorola/internal/security/securevault/SecureVaultInfo$CheckinPolicies;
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
    name = "CheckinPolicies"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist CREDENTIAL_TYPE:I = 0x3

.field public static final whitelist DAILY_TRANSFER_APP_COUNT:I = 0x4

.field public static final whitelist PROFILE_CREDENTIAL_RESET:I = 0x5

.field public static final whitelist SHARE_TOOL:I = 0x0

.field public static final whitelist USAGE_OF_BIOMETRICS:I = 0x1

.field public static final whitelist USAGE_OF_CREDENTIALS:I = 0x2
