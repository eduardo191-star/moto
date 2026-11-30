.class public interface abstract Lcom/android/server/nearby/provider/AbstractDiscoveryProvider$Listener;
.super Ljava/lang/Object;
.source "AbstractDiscoveryProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/provider/AbstractDiscoveryProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Listener"
.end annotation


# virtual methods
.method public abstract onError(I)V
.end method

.method public abstract onNearbyDeviceDiscovered(Landroid/nearby/NearbyDeviceParcelable;)V
.end method
