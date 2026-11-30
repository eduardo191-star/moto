.class public interface abstract Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserCallback;
.super Ljava/lang/Object;
.source "MdnsAdvertiser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "AdvertiserCallback"
.end annotation


# virtual methods
.method public abstract onRegisterServiceFailed(II)V
.end method

.method public abstract onRegisterServiceSucceeded(ILandroid/net/nsd/NsdServiceInfo;)V
.end method
