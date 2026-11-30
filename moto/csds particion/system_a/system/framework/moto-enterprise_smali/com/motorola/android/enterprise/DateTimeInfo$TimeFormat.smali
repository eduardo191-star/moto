.class public interface abstract annotation Lcom/motorola/android/enterprise/DateTimeInfo$TimeFormat;
.super Ljava/lang/Object;
.source "DateTimeInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/android/enterprise/DateTimeInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "TimeFormat"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final H12:I = 0x1

.field public static final H24:I = 0x2

.field public static final LOCALE_DEFAULT:I = 0x0

.field public static final USER_DEFINED:I = 0x3
