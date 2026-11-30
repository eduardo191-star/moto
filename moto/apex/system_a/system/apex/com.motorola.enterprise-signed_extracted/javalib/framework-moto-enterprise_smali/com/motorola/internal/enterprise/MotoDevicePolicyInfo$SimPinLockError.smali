.class public interface abstract annotation Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo$SimPinLockError;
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
    name = "SimPinLockError"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist EMPTY_SLOT:I = 0x2

.field public static final whitelist FAILED_TO_LOCK:I = 0x4

.field public static final whitelist FAILED_TO_UNLOCK:I = 0x7

.field public static final whitelist INCORRECT_ORIGINAL_PIN:I = 0x9

.field public static final whitelist INVALID_ERRNO:I = -0x1

.field public static final whitelist INVALID_SIM_FORMAT:I = 0x1

.field public static final whitelist INVALID_STATE:I = 0x8

.field public static final whitelist NO_ERROR:I = 0x0

.field public static final whitelist NO_POLICY_FOR_SIM_CARD:I = 0x6

.field public static final whitelist NO_POLICY_FOR_SLOT:I = 0x5

.field public static final whitelist POLICY_ALREADY_APPLIED:I = 0x3

.field public static final whitelist SIM_CARD_ALREADY_LOCKED:I = 0xa
