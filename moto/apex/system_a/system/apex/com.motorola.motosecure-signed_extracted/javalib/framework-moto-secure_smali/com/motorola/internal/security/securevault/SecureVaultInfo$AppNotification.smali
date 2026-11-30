.class public interface abstract annotation Lcom/motorola/internal/security/securevault/SecureVaultInfo$AppNotification;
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
    name = "AppNotification"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist DISPLAY_NOTIFICATION:I = 0x0

.field public static final whitelist NOT_DISPLAY_NOTIFICATION:I = 0x1

.field public static final whitelist NOT_DISPLAY_SENSITIVE_DATA:I = 0x2
