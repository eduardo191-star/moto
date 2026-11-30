.class public Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;
.super Ljava/lang/Object;
.source "SupplicantStaIfaceHal.java"


# instance fields
.field public final isProximityRangingSupported:Z

.field public isUsdPublisherSupported:Z

.field public final isUsdSubscriberSupported:Z

.field public final maxLocalSsiLengthBytes:I

.field public final maxMatchFilterLengthBytes:I

.field public final maxNumPublishSessions:I

.field public final maxNumSubscribeSessions:I

.field public final maxServiceNameLengthBytes:I


# direct methods
.method public constructor <init>(ZZIIIIIZ)V
    .registers 9

    .line 2470
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2471
    iput-boolean p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;->isUsdPublisherSupported:Z

    .line 2472
    iput-boolean p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;->isUsdSubscriberSupported:Z

    .line 2473
    iput p3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;->maxLocalSsiLengthBytes:I

    .line 2474
    iput p4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;->maxServiceNameLengthBytes:I

    .line 2475
    iput p5, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;->maxMatchFilterLengthBytes:I

    .line 2476
    iput p6, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;->maxNumPublishSessions:I

    .line 2477
    iput p7, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;->maxNumSubscribeSessions:I

    .line 2478
    iput-boolean p8, p0, Lcom/android/server/wifi/SupplicantStaIfaceHal$UsdCapabilitiesInternal;->isProximityRangingSupported:Z

    return-void
.end method
