.class Landroid/net/connectivity/com/android/server/NsdService$MDnsEventCallback;
.super Landroid/net/connectivity/android/net/mdns/aidl/IMDnsEventListener$Stub;
.source "NsdService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/NsdService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MDnsEventCallback"
.end annotation


# instance fields
.field private final mHandler:Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;)V
    .registers 2

    .line 2753
    invoke-direct {p0}, Landroid/net/connectivity/android/net/mdns/aidl/IMDnsEventListener$Stub;-><init>()V

    .line 2754
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$MDnsEventCallback;->mHandler:Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    return-void
.end method


# virtual methods
.method public getInterfaceHash()Ljava/lang/String;
    .registers 1

    .line 2788
    const-string p0, "ae4cfe565d66acc7d816aabd0dfab991e64031ab"

    return-object p0
.end method

.method public getInterfaceVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public onGettingServiceAddressStatus(Landroid/net/connectivity/android/net/mdns/aidl/GetAddressInfo;)V
    .registers 5

    .line 2777
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$MDnsEventCallback;->mHandler:Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    iget v0, p1, Landroid/net/connectivity/android/net/mdns/aidl/GetAddressInfo;->result:I

    iget v1, p1, Landroid/net/connectivity/android/net/mdns/aidl/GetAddressInfo;->id:I

    const/16 v2, 0x14

    invoke-virtual {p0, v2, v0, v1, p1}, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public onServiceDiscoveryStatus(Landroid/net/connectivity/android/net/mdns/aidl/DiscoveryInfo;)V
    .registers 5

    .line 2765
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$MDnsEventCallback;->mHandler:Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    iget v0, p1, Landroid/net/connectivity/android/net/mdns/aidl/DiscoveryInfo;->result:I

    iget v1, p1, Landroid/net/connectivity/android/net/mdns/aidl/DiscoveryInfo;->id:I

    const/16 v2, 0x14

    invoke-virtual {p0, v2, v0, v1, p1}, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public onServiceRegistrationStatus(Landroid/net/connectivity/android/net/mdns/aidl/RegistrationInfo;)V
    .registers 5

    .line 2759
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$MDnsEventCallback;->mHandler:Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    iget v0, p1, Landroid/net/connectivity/android/net/mdns/aidl/RegistrationInfo;->result:I

    iget v1, p1, Landroid/net/connectivity/android/net/mdns/aidl/RegistrationInfo;->id:I

    const/16 v2, 0x14

    invoke-virtual {p0, v2, v0, v1, p1}, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public onServiceResolutionStatus(Landroid/net/connectivity/android/net/mdns/aidl/ResolutionInfo;)V
    .registers 5

    .line 2771
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$MDnsEventCallback;->mHandler:Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    iget v0, p1, Landroid/net/connectivity/android/net/mdns/aidl/ResolutionInfo;->result:I

    iget v1, p1, Landroid/net/connectivity/android/net/mdns/aidl/ResolutionInfo;->id:I

    const/16 v2, 0x14

    invoke-virtual {p0, v2, v0, v1, p1}, Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method
