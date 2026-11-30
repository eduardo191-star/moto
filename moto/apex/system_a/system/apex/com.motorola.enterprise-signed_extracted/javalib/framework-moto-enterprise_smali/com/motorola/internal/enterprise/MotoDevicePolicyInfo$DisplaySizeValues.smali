.class public interface abstract annotation Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo$DisplaySizeValues;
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
    name = "DisplaySizeValues"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist DEFAULT:I = 0x2

.field public static final whitelist LARGE:I = 0x3

.field public static final whitelist LARGER:I = 0x4

.field public static final whitelist LARGEST:I = 0x5

.field public static final whitelist SMALL:I = 0x1

.field public static final whitelist UNSPECIFIED:I = -0x1
