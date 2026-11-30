.class Landroid/net/connectivity/com/android/server/NsdService$DiscoveryManagerRequest;
.super Landroid/net/connectivity/com/android/server/NsdService$JavaBackendClientRequest;
.source "NsdService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/NsdService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DiscoveryManagerRequest"
.end annotation


# instance fields
.field private final mListener:Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;


# direct methods
.method static bridge synthetic -$$Nest$fgetmListener(Landroid/net/connectivity/com/android/server/NsdService$DiscoveryManagerRequest;)Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryManagerRequest;->mListener:Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;

    return-object p0
.end method

.method private constructor <init>(ILandroid/net/connectivity/com/android/server/NsdService$MdnsListener;Landroid/net/Network;JZ)V
    .registers 14

    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p3

    move-wide v3, p4

    move v5, p6

    .line 3555
    invoke-direct/range {v0 .. v6}, Landroid/net/connectivity/com/android/server/NsdService$JavaBackendClientRequest;-><init>(ILandroid/net/Network;JZLandroid/net/connectivity/com/android/server/NsdService-IA;)V

    .line 3556
    iput-object p2, v0, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryManagerRequest;->mListener:Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;

    return-void
.end method

.method synthetic constructor <init>(ILandroid/net/connectivity/com/android/server/NsdService$MdnsListener;Landroid/net/Network;JZLandroid/net/connectivity/com/android/server/NsdService-IA;)V
    .registers 8

    .line 0
    invoke-direct/range {p0 .. p6}, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryManagerRequest;-><init>(ILandroid/net/connectivity/com/android/server/NsdService$MdnsListener;Landroid/net/Network;JZ)V

    return-void
.end method


# virtual methods
.method public getRequestDescriptor()Ljava/lang/String;
    .registers 2

    .line 3562
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryManagerRequest;->mListener:Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/NsdService$JavaBackendClientRequest;->getRequestedNetwork()Landroid/net/Network;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Discovery/%s, net=%s"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected usingLocalNetworkPermission()Z
    .registers 2

    .line 3567
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$DiscoveryManagerRequest;->mListener:Landroid/net/connectivity/com/android/server/NsdService$MdnsListener;

    instance-of v0, v0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;

    if-nez v0, :cond_c

    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mUsingFallbackPermission:Z

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method
