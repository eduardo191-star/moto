.class public interface abstract annotation Lcom/motorola/android/enterpriseinternal/securevault/SecureVault$CheckinPolicies;
.super Ljava/lang/Object;
.source "SecureVault.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/android/enterpriseinternal/securevault/SecureVault;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "CheckinPolicies"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final CREDENTIAL_TYPE:I = 0x3

.field public static final SHARE_TOOL:I = 0x0

.field public static final USAGE_OF_BIOMETRICS:I = 0x1

.field public static final USAGE_OF_CREDENTIALS:I = 0x2
