.class public interface abstract annotation Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo$KeyRemappingGesture;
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
    name = "KeyRemappingGesture"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist DOUBLE_PRESS_POWER_KEY:I = 0x0

.field public static final whitelist DOUBLE_PRESS_RED_KEY:I = 0x5

.field public static final whitelist LONG_PRESS_POWER_KEY:I = 0x1

.field public static final whitelist LONG_PRESS_RED_KEY:I = 0x4

.field public static final whitelist SIDE_KEY:I = 0x2

.field public static final whitelist SINGLE_PRESS_RED_KEY:I = 0x3
