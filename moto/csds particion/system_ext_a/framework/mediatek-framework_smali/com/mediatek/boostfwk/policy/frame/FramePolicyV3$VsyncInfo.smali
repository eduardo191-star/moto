.class Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$VsyncInfo;
.super Ljava/lang/Object;
.source "FramePolicyV3.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "VsyncInfo"
.end annotation


# instance fields
.field blacklist frameId:J

.field blacklist vsyncDeadlineTime:J

.field blacklist vsyncWakeUpTime:J


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 1422
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$VsyncInfo-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/mediatek/boostfwk/policy/frame/FramePolicyV3$VsyncInfo;-><init>()V

    return-void
.end method
