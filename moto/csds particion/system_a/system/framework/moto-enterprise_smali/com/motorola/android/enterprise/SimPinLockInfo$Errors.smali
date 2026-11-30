.class public interface abstract annotation Lcom/motorola/android/enterprise/SimPinLockInfo$Errors;
.super Ljava/lang/Object;
.source "SimPinLockInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/android/enterprise/SimPinLockInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "Errors"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final EMPTY_SLOT:I = 0x2

.field public static final FAILED_TO_LOCK:I = 0x4

.field public static final FAILED_TO_UNLOCK:I = 0x7

.field public static final INCORRECT_ORIGINAL_PIN:I = 0x9

.field public static final INVALID_ERRNO:I = -0x1

.field public static final INVALID_SIM_FORMAT:I = 0x1

.field public static final INVALID_STATE:I = 0x8

.field public static final NO_ERROR:I = 0x0

.field public static final NO_POLICY_FOR_SIM_CARD:I = 0x6

.field public static final NO_POLICY_FOR_SLOT:I = 0x5

.field public static final POLICY_ALREADY_APPLIED:I = 0x3

.field public static final SIM_CARD_ALREADY_LOCKED:I = 0xa
