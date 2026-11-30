.class Landroid/net/connectivity/com/android/server/NsdService$AdvertiserClientRequest;
.super Landroid/net/connectivity/com/android/server/NsdService$JavaBackendClientRequest;
.source "NsdService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/NsdService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AdvertiserClientRequest"
.end annotation


# instance fields
.field private final mServiceFullName:Ljava/lang/String;


# direct methods
.method private constructor <init>(ILandroid/net/Network;Ljava/lang/String;JZ)V
    .registers 14

    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-wide v3, p4

    move v5, p6

    .line 3531
    invoke-direct/range {v0 .. v6}, Landroid/net/connectivity/com/android/server/NsdService$JavaBackendClientRequest;-><init>(ILandroid/net/Network;JZLandroid/net/connectivity/com/android/server/NsdService-IA;)V

    .line 3532
    iput-object p3, v0, Landroid/net/connectivity/com/android/server/NsdService$AdvertiserClientRequest;->mServiceFullName:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(ILandroid/net/Network;Ljava/lang/String;JZLandroid/net/connectivity/com/android/server/NsdService-IA;)V
    .registers 8

    .line 0
    invoke-direct/range {p0 .. p6}, Landroid/net/connectivity/com/android/server/NsdService$AdvertiserClientRequest;-><init>(ILandroid/net/Network;Ljava/lang/String;JZ)V

    return-void
.end method


# virtual methods
.method public getRequestDescriptor()Ljava/lang/String;
    .registers 2

    .line 3538
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$AdvertiserClientRequest;->mServiceFullName:Ljava/lang/String;

    .line 3539
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/NsdService$JavaBackendClientRequest;->getRequestedNetwork()Landroid/net/Network;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 3538
    const-string v0, "Advertiser: serviceFullName=%s, net=%s"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected usingLocalNetworkPermission()Z
    .registers 1

    .line 3544
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;->mUsingFallbackPermission:Z

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method
