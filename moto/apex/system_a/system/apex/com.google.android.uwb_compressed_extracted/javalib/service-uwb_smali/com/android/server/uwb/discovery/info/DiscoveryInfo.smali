.class public Lcom/android/server/uwb/discovery/info/DiscoveryInfo;
.super Ljava/lang/Object;
.source "DiscoveryInfo.java"


# instance fields
.field public final advertiseInfo:Ljava/util/Optional;

.field public final scanInfo:Ljava/util/Optional;

.field public transportClientInfo:Ljava/util/Optional;

.field public final transportType:Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;


# direct methods
.method public constructor <init>(Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;)V
    .registers 5

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/android/server/uwb/discovery/info/DiscoveryInfo;->transportType:Lcom/android/server/uwb/discovery/info/DiscoveryInfo$TransportType;

    .line 29
    iput-object p2, p0, Lcom/android/server/uwb/discovery/info/DiscoveryInfo;->scanInfo:Ljava/util/Optional;

    .line 30
    iput-object p3, p0, Lcom/android/server/uwb/discovery/info/DiscoveryInfo;->advertiseInfo:Ljava/util/Optional;

    .line 31
    iput-object p4, p0, Lcom/android/server/uwb/discovery/info/DiscoveryInfo;->transportClientInfo:Ljava/util/Optional;

    return-void
.end method
