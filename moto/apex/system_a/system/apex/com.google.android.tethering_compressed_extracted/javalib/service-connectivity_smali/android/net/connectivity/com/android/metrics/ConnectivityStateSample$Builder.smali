.class public final Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample$Builder;
.super Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;
.source "ConnectivityStateSample.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 469
    invoke-static {}, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->-$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public setConnectionDurationPerTransports(Landroid/net/connectivity/com/android/metrics/ConnectionDurationPerTransports;)Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample$Builder;
    .registers 3

    .line 574
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 575
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->-$$Nest$msetConnectionDurationPerTransports(Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;Landroid/net/connectivity/com/android/metrics/ConnectionDurationPerTransports;)V

    return-object p0
.end method

.method public setNetworkCountPerTransports(Landroid/net/connectivity/com/android/metrics/NetworkCountPerTransports;)Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample$Builder;
    .registers 3

    .line 503
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 504
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->-$$Nest$msetNetworkCountPerTransports(Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;Landroid/net/connectivity/com/android/metrics/NetworkCountPerTransports;)V

    return-object p0
.end method

.method public setNetworkRequestCount(Landroid/net/connectivity/com/android/metrics/NetworkRequestCount;)Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample$Builder;
    .registers 3

    .line 645
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 646
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->-$$Nest$msetNetworkRequestCount(Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;Landroid/net/connectivity/com/android/metrics/NetworkRequestCount;)V

    return-object p0
.end method

.method public setNetworks(Landroid/net/connectivity/com/android/metrics/NetworkList;)Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample$Builder;
    .registers 3

    .line 716
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 717
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->-$$Nest$msetNetworks(Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;Landroid/net/connectivity/com/android/metrics/NetworkList;)V

    return-object p0
.end method

.method public setSatelliteAccessInfo(Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;)Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample$Builder;
    .registers 3

    .line 787
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 788
    iget-object v0, p0, Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite$Builder;->instance:Landroid/net/connectivity/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;->-$$Nest$msetSatelliteAccessInfo(Landroid/net/connectivity/com/android/metrics/ConnectivityStateSample;Landroid/net/connectivity/com/android/metrics/SatelliteAccessInfo;)V

    return-object p0
.end method
