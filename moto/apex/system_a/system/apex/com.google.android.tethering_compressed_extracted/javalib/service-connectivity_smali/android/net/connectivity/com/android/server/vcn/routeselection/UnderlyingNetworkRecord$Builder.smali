.class Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;
.super Ljava/lang/Object;
.source "UnderlyingNetworkRecord.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Builder"
.end annotation


# instance fields
.field mIsBlocked:Z

.field private mLinkProperties:Landroid/net/LinkProperties;

.field private final mNetwork:Landroid/net/Network;

.field private mNetworkCapabilities:Landroid/net/NetworkCapabilities;

.field mWasIsBlockedSet:Z


# direct methods
.method constructor <init>(Landroid/net/Network;)V
    .registers 2

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 103
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;->mNetwork:Landroid/net/Network;

    return-void
.end method


# virtual methods
.method build()Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;
    .registers 5

    .line 134
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;->isValid()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 139
    new-instance v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;->mNetwork:Landroid/net/Network;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;->mLinkProperties:Landroid/net/LinkProperties;

    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;->mIsBlocked:Z

    invoke-direct {v0, v1, v2, v3, p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;-><init>(Landroid/net/Network;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Z)V

    return-object v0

    .line 135
    :cond_14
    const-string p0, "Called build before UnderlyingNetworkRecord was valid"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method getNetwork()Landroid/net/Network;
    .registers 1

    .line 108
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;->mNetwork:Landroid/net/Network;

    return-object p0
.end method

.method isValid()Z
    .registers 2

    .line 130
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    if-eqz v0, :cond_e

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;->mLinkProperties:Landroid/net/LinkProperties;

    if-eqz v0, :cond_e

    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;->mWasIsBlockedSet:Z

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method setIsBlocked(Z)V
    .registers 2

    .line 125
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;->mIsBlocked:Z

    const/4 p1, 0x1

    .line 126
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;->mWasIsBlockedSet:Z

    return-void
.end method

.method setLinkProperties(Landroid/net/LinkProperties;)V
    .registers 2

    .line 121
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;->mLinkProperties:Landroid/net/LinkProperties;

    return-void
.end method

.method setNetworkCapabilities(Landroid/net/NetworkCapabilities;)V
    .registers 2

    .line 112
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    return-void
.end method
