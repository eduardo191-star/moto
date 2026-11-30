.class public abstract Landroid/net/wifi/rtt/ContinuousRangingResultCallback;
.super Ljava/lang/Object;
.source "ContinuousRangingResultCallback.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/rtt/ContinuousRangingResultCallback$RangingTerminateReason;,
        Landroid/net/wifi/rtt/ContinuousRangingResultCallback$RangingFailureReason;
    }
.end annotation


# static fields
.field public static final blacklist FAILURE_REASON_GENERIC:I = 0x1

.field public static final blacklist FAILURE_REASON_RTT_BUSY:I = 0x3

.field public static final blacklist FAILURE_REASON_RTT_NOT_AVAILABLE:I = 0x2

.field public static final blacklist FAILURE_REASON_RTT_PD_NEGOTIATION_FAILED:I = 0x4

.field public static final blacklist TERMINATE_REASON_ABORT_CONCURRENCY:I = 0x4

.field public static final blacklist TERMINATE_REASON_RECEIVED_RTT_TERMINATE:I = 0x5

.field public static final blacklist TERMINATE_REASON_TIMEOUT:I = 0x2

.field public static final blacklist TERMINATE_REASON_UNKNOWN:I = 0x1

.field public static final blacklist TERMINATE_REASON_USER_REQUEST:I = 0x3


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract blacklist onRangingFailure(I)V
.end method

.method public abstract blacklist onRangingResults(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/wifi/rtt/RangingResult;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract blacklist onRangingStopped(I)V
.end method
