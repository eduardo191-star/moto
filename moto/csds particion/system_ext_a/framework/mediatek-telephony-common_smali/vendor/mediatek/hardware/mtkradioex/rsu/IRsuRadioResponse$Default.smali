.class public Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse$Default;
.super Ljava/lang/Object;
.source "IRsuRadioResponse.java"

# interfaces
.implements Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/mtkradioex/rsu/IRsuRadioResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 2

    .line 32
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 28
    const-string v0, ""

    return-object v0
.end method

.method public blacklist getInterfaceVersion()I
    .registers 2

    .line 24
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist sendRsuResponse(Landroid/hardware/radio/RadioResponseInfo;Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;)V
    .registers 3
    .param p1, "info"    # Landroid/hardware/radio/RadioResponseInfo;
    .param p2, "rri"    # Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 21
    return-void
.end method
