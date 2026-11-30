.class abstract Landroid/net/connectivity/com/android/server/NsdService$JavaBackendClientRequest;
.super Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;
.source "NsdService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/NsdService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "JavaBackendClientRequest"
.end annotation


# instance fields
.field private final mRequestedNetwork:Landroid/net/Network;


# direct methods
.method private constructor <init>(ILandroid/net/Network;JZ)V
    .registers 12

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-wide v2, p3

    move v4, p5

    .line 3514
    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/NsdService$ClientRequest;-><init>(IJZLandroid/net/connectivity/com/android/server/NsdService-IA;)V

    .line 3515
    iput-object p2, v0, Landroid/net/connectivity/com/android/server/NsdService$JavaBackendClientRequest;->mRequestedNetwork:Landroid/net/Network;

    return-void
.end method

.method synthetic constructor <init>(ILandroid/net/Network;JZLandroid/net/connectivity/com/android/server/NsdService-IA;)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p5}, Landroid/net/connectivity/com/android/server/NsdService$JavaBackendClientRequest;-><init>(ILandroid/net/Network;JZ)V

    return-void
.end method


# virtual methods
.method public getRequestedNetwork()Landroid/net/Network;
    .registers 1

    .line 3520
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$JavaBackendClientRequest;->mRequestedNetwork:Landroid/net/Network;

    return-object p0
.end method
