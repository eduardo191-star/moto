.class Landroid/net/connectivity/com/android/server/NsdService$AdvertisingArgs;
.super Ljava/lang/Object;
.source "NsdService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/NsdService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AdvertisingArgs"
.end annotation


# instance fields
.field public final advertisingRequest:Landroid/net/nsd/AdvertisingRequest;

.field public final connector:Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;Landroid/net/nsd/AdvertisingRequest;)V
    .registers 3

    .line 3021
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3022
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$AdvertisingArgs;->connector:Landroid/net/connectivity/com/android/server/NsdService$NsdServiceConnector;

    .line 3023
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/NsdService$AdvertisingArgs;->advertisingRequest:Landroid/net/nsd/AdvertisingRequest;

    return-void
.end method
