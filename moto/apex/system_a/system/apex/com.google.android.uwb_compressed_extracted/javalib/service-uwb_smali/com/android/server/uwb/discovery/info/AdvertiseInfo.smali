.class public Lcom/android/server/uwb/discovery/info/AdvertiseInfo;
.super Ljava/lang/Object;
.source "AdvertiseInfo.java"


# instance fields
.field public final advertisingSetParameters:Landroid/bluetooth/le/AdvertisingSetParameters;


# direct methods
.method public constructor <init>(Landroid/bluetooth/le/AdvertisingSetParameters;Lcom/android/server/uwb/discovery/ble/DiscoveryAdvertisement;)V
    .registers 3

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/android/server/uwb/discovery/info/AdvertiseInfo;->advertisingSetParameters:Landroid/bluetooth/le/AdvertisingSetParameters;

    return-void
.end method
