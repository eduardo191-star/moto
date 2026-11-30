.class public interface abstract annotation Lcom/motorola/android/enterpriseinternal/securevault/SecureVault$AppNotificationType;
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
    name = "AppNotificationType"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final DISPLAY_NOTIFICATION:I = 0x0

.field public static final NOT_DISPLAY_NOTIFICATION:I = 0x1

.field public static final NOT_DISPLAY_SENSITIVE_DATA:I = 0x2
