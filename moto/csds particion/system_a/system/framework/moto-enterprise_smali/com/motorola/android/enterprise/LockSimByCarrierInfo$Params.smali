.class public interface abstract annotation Lcom/motorola/android/enterprise/LockSimByCarrierInfo$Params;
.super Ljava/lang/Object;
.source "LockSimByCarrierInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/android/enterprise/LockSimByCarrierInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "Params"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final BUNDLE_ARRAY:Ljava/lang/String; = "lock_sim_by_carrier_bundle_array"

.field public static final MCC:Ljava/lang/String; = "lock_sim_by_carrier_mcc"

.field public static final MNC:Ljava/lang/String; = "lock_sim_by_carrier_mnc"

.field public static final STATE:Ljava/lang/String; = "lock_sim_by_carrier_state"
