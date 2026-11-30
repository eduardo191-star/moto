.class public interface abstract annotation Lcom/motorola/android/enterprise/LicenseSystemInfo$ResultType;
.super Ljava/lang/Object;
.source "LicenseSystemInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/android/enterprise/LicenseSystemInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "ResultType"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final INVALID_DATA:I = 0x4

.field public static final INVALID_REQUEST_SALT:I = 0x2

.field public static final INVALID_SIGNATURE:I = 0x3

.field public static final NO_CONNECTION:I = 0x6

.field public static final SERVER_ERROR:I = 0x1

.field public static final SUCCESS:I = 0x0

.field public static final UNKNOWN_ERROR:I = 0x5
