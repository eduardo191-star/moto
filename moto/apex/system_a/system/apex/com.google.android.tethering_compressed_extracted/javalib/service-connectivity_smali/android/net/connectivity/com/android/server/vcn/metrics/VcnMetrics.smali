.class public Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;
.super Ljava/lang/Object;
.source "VcnMetrics.java"


# static fields
.field public static final TRANSPORT_MASK_CELLULAR:I = 0x1

.field public static final TRANSPORT_MASK_NONE:I = 0x10000000

.field public static final TRANSPORT_MASK_UNSPECIFIED:I = 0x0

.field public static final TRANSPORT_MASK_WIFI:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public logEnterSafeMode(I)V
    .registers 3

    const/16 p0, 0x498

    const/4 v0, 0x1

    .line 105
    invoke-static {p0, p1, v0, v0}, Landroid/net/connectivity/com/android/server/vcn/metrics/VcnStatsLog;->write(IIIZ)V

    return-void
.end method

.method public logExitSafeMode(I)V
    .registers 4

    const/4 p0, 0x1

    const/4 v0, 0x0

    const/16 v1, 0x498

    .line 114
    invoke-static {v1, p1, p0, v0}, Landroid/net/connectivity/com/android/server/vcn/metrics/VcnStatsLog;->write(IIIZ)V

    return-void
.end method

.method public logUnderlyingNetworkSwitched(III)V
    .registers 4

    const/16 p0, 0x4b4

    .line 203
    invoke-static {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/vcn/metrics/VcnStatsLog;->write(IIII)V

    return-void
.end method

.method public logValidatedUnderlyingNetworkCount(II)V
    .registers 3

    const/16 p0, 0x49a

    .line 194
    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/vcn/metrics/VcnStatsLog;->write(III)V

    return-void
.end method

.method public logVcnGatewayTeardown(II)V
    .registers 4

    const/16 p0, 0x498

    const/4 v0, 0x0

    .line 126
    invoke-static {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/vcn/metrics/VcnStatsLog;->write(IIIZ)V

    return-void
.end method

.method public logVcnNetworkConnected(II)V
    .registers 5

    const/4 p0, 0x1

    const/4 v0, 0x0

    const/16 v1, 0x499

    .line 135
    invoke-static {v1, p1, p2, p0, v0}, Landroid/net/connectivity/com/android/server/vcn/metrics/VcnStatsLog;->write(IIIZZ)V

    return-void
.end method

.method public logVcnNetworkNotConnected(II)V
    .registers 4

    const/16 p0, 0x499

    const/4 v0, 0x0

    .line 148
    invoke-static {p0, p1, p2, v0, v0}, Landroid/net/connectivity/com/android/server/vcn/metrics/VcnStatsLog;->write(IIIZZ)V

    return-void
.end method

.method public logVcnNetworkNotValidated(II)V
    .registers 5

    const/4 p0, 0x1

    const/4 v0, 0x0

    const/16 v1, 0x499

    .line 168
    invoke-static {v1, p1, p2, p0, v0}, Landroid/net/connectivity/com/android/server/vcn/metrics/VcnStatsLog;->write(IIIZZ)V

    return-void
.end method

.method public logVcnNetworkValidated(II)V
    .registers 4

    const/16 p0, 0x499

    const/4 v0, 0x1

    .line 158
    invoke-static {p0, p1, p2, v0, v0}, Landroid/net/connectivity/com/android/server/vcn/metrics/VcnStatsLog;->write(IIIZZ)V

    return-void
.end method

.method public logVcnNetworkValidationStatus(IIII)V
    .registers 5

    const/16 p0, 0x4d2

    .line 182
    invoke-static {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/vcn/metrics/VcnStatsLog;->write(IIIII)V

    return-void
.end method
