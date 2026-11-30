.class public interface abstract annotation Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo$TimeFormat;
.super Ljava/lang/Object;
.source "MotoDevicePolicyInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "TimeFormat"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist H12:I = 0x1

.field public static final whitelist H24:I = 0x2

.field public static final whitelist LOCALE_DEFAULT:I = 0x0

.field public static final whitelist USER_DEFINED:I = 0x3
