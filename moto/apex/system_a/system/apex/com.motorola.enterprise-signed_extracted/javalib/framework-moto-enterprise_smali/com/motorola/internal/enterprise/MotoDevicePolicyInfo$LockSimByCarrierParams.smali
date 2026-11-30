.class public interface abstract annotation Lcom/motorola/internal/enterprise/MotoDevicePolicyInfo$LockSimByCarrierParams;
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
    name = "LockSimByCarrierParams"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist BUNDLE_ARRAY:Ljava/lang/String; = "lock_sim_by_carrier_bundle_array"

.field public static final whitelist MCC:Ljava/lang/String; = "lock_sim_by_carrier_mcc"

.field public static final whitelist MNC:Ljava/lang/String; = "lock_sim_by_carrier_mnc"

.field public static final whitelist STATE:Ljava/lang/String; = "lock_sim_by_carrier_state"
