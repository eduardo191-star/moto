.class public Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;
.super Lcom/mediatek/internal/telephony/MtkRadioExServiceProxy;
.source "MtkRadioExNetworkProxy.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "MtkRadioExNetworkProxy"


# instance fields
.field private volatile blacklist mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 33
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkRadioExServiceProxy;-><init>()V

    .line 35
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    return-void
.end method


# virtual methods
.method public blacklist abortFemtocellList(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 119
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 120
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 121
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->abortFemtocellList(II)V

    goto :goto_19

    .line 124
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->abortFemtocellList(I)V

    .line 126
    :goto_19
    return-void
.end method

.method public blacklist cancelAvailableNetworks(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 137
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 138
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 139
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->cancelAvailableNetworks(II)V

    goto :goto_19

    .line 142
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->cancelAvailableNetworks(I)V

    .line 144
    :goto_19
    return-void
.end method

.method public blacklist cfgA2offset(III)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "offset"    # I
    .param p3, "threshBound"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 157
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 158
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 159
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->cfgA2offset(IIII)V

    goto :goto_19

    .line 162
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->cfgA2offset(III)V

    .line 164
    :goto_19
    return-void
.end method

.method public blacklist cfgB1offset(III)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "offset"    # I
    .param p3, "threshBound"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 177
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 178
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 179
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->cfgB1offset(IIII)V

    goto :goto_19

    .line 182
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->cfgB1offset(III)V

    .line 184
    :goto_19
    return-void
.end method

.method public blacklist clear()V
    .registers 2

    .line 82
    sget-object v0, Lcom/mediatek/internal/telephony/MtkRIL;->RADIO_HAL_VERSION_MTK_UNKNOWN:Lcom/android/internal/telephony/HalVersion;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    .line 83
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    .line 84
    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    .line 85
    return-void
.end method

.method public blacklist clearLteAvailableFile(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 195
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 196
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 197
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->clearLteAvailableFile(II)V

    goto :goto_19

    .line 200
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->clearLteAvailableFile(I)V

    .line 202
    :goto_19
    return-void
.end method

.method public blacklist deactivateNrScgCommunication(IZZ)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "deactivate"    # Z
    .param p3, "allowSCGAdd"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 216
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 217
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 218
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->deactivateNrScgCommunication(IZZI)V

    goto :goto_19

    .line 221
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->deactivateNrScgCommunication(IZZ)V

    .line 223
    :goto_19
    return-void
.end method

.method public blacklist disableNR(IZ)V
    .registers 4
    .param p1, "serial"    # I
    .param p2, "enable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1367
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 1369
    :cond_7
    if-eqz p2, :cond_b

    const/4 v0, 0x7

    goto :goto_c

    :cond_b
    const/4 v0, 0x1

    :goto_c
    invoke-virtual {p0, p1, v0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->setNROption(II)V

    .line 1370
    return-void
.end method

.method public blacklist enableCAPlusBandWidthFilter(IZ)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "enable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 264
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 265
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 266
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->enableCAPlusBandWidthFilter(IZI)V

    goto :goto_19

    .line 269
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->enableCAPlusBandWidthFilter(IZ)V

    .line 271
    :goto_19
    return-void
.end method

.method public blacklist enableSCGfailure(IZIII)V
    .registers 21
    .param p1, "serial"    # I
    .param p2, "enable"    # Z
    .param p3, "T1"    # I
    .param p4, "P1"    # I
    .param p5, "T2"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 285
    move-object v0, p0

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_8

    return-void

    .line 286
    :cond_8
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 287
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v8, 0x0

    move/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    invoke-interface/range {v2 .. v8}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->enableSCGfailure(IZIIII)V

    goto :goto_2e

    .line 290
    :cond_1f
    iget-object v9, v0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    move/from16 v10, p1

    move/from16 v11, p2

    move/from16 v12, p3

    move/from16 v13, p4

    move/from16 v14, p5

    invoke-interface/range {v9 .. v14}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->enableSCGfailure(IZIII)V

    .line 292
    :goto_2e
    return-void
.end method

.method public blacklist get4x4MimoEnabled(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 303
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 304
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 305
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->get4x4MimoEnabled(II)V

    goto :goto_19

    .line 308
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->get4x4MimoEnabled(I)V

    .line 310
    :goto_19
    return-void
.end method

.method public blacklist getAidl()Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;
    .registers 2

    .line 74
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    return-object v0
.end method

.method public blacklist getAllBandMode(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 321
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 322
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 323
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getAllBandMode(II)V

    goto :goto_19

    .line 326
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getAllBandMode(I)V

    .line 328
    :goto_19
    return-void
.end method

.method public blacklist getApcInfo(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 339
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 340
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 341
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getApcInfo(II)V

    goto :goto_19

    .line 344
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getApcInfo(I)V

    .line 346
    :goto_19
    return-void
.end method

.method public blacklist getAvailableNetworksWithAct(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 357
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 358
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 359
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getAvailableNetworksWithAct(II)V

    goto :goto_19

    .line 362
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getAvailableNetworksWithAct(I)V

    .line 364
    :goto_19
    return-void
.end method

.method public blacklist getBandMode(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 375
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 376
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 377
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getBandMode(II)V

    goto :goto_19

    .line 380
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getBandMode(I)V

    .line 382
    :goto_19
    return-void
.end method

.method public blacklist getBandPriorityList(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 393
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 394
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 395
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getBandPriorityList(II)V

    goto :goto_19

    .line 398
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getBandPriorityList(I)V

    .line 400
    :goto_19
    return-void
.end method

.method public blacklist getCALinkCapabilityList(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "linkType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 416
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 417
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 418
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getCALinkCapabilityList(III)V

    goto :goto_19

    .line 421
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getCALinkCapabilityList(II)V

    .line 423
    :goto_19
    return-void
.end method

.method public blacklist getCALinkEnableStatus(ILjava/lang/String;I)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "bandsCombo"    # Ljava/lang/String;
    .param p3, "linkType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 440
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 441
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 442
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getCALinkEnableStatus(ILjava/lang/String;II)V

    goto :goto_19

    .line 445
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getCALinkEnableStatus(ILjava/lang/String;I)V

    .line 447
    :goto_19
    return-void
.end method

.method public blacklist getCaBandMode(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "primaryBandId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 459
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 460
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 461
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getCaBandMode(III)V

    goto :goto_19

    .line 464
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getCaBandMode(II)V

    .line 466
    :goto_19
    return-void
.end method

.method public blacklist getCampedFemtoCellInfo(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 477
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 478
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 479
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getCampedFemtoCellInfo(II)V

    goto :goto_19

    .line 482
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getCampedFemtoCellInfo(I)V

    .line 484
    :goto_19
    return-void
.end method

.method public blacklist getCurrentPOLList(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 495
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 496
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 497
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getCurrentPOLList(II)V

    goto :goto_19

    .line 500
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getCurrentPOLList(I)V

    .line 502
    :goto_19
    return-void
.end method

.method public blacklist getDeactivateNrScgCommunication(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 513
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 514
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 515
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getDeactivateNrScgCommunication(II)V

    goto :goto_19

    .line 518
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getDeactivateNrScgCommunication(I)V

    .line 520
    :goto_19
    return-void
.end method

.method public blacklist getDisable2G(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 531
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 532
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 533
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getDisable2G(II)V

    goto :goto_19

    .line 536
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getDisable2G(I)V

    .line 538
    :goto_19
    return-void
.end method

.method public blacklist getFemtocellList(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 549
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 550
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 551
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getFemtocellList(II)V

    goto :goto_19

    .line 554
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getFemtocellList(I)V

    .line 556
    :goto_19
    return-void
.end method

.method public blacklist getIWlanRegistrationState(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 567
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 568
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 569
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getIWlanRegistrationState(II)V

    goto :goto_19

    .line 572
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getIWlanRegistrationState(I)V

    .line 574
    :goto_19
    return-void
.end method

.method public blacklist getLte1xRttCellList(IZ)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "available"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 586
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 587
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 588
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getLte1xRttCellList(IZI)V

    goto :goto_19

    .line 591
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getLte1xRttCellList(IZ)V

    .line 593
    :goto_19
    return-void
.end method

.method public blacklist getLteBsrTimer(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 604
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 605
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 606
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getLteBsrTimer(II)V

    goto :goto_19

    .line 609
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getLteBsrTimer(I)V

    .line 611
    :goto_19
    return-void
.end method

.method public blacklist getLteData(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 622
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 623
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 624
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getLteData(II)V

    goto :goto_19

    .line 627
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getLteData(I)V

    .line 629
    :goto_19
    return-void
.end method

.method public blacklist getLteRRCState(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 640
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 641
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 642
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getLteRRCState(II)V

    goto :goto_19

    .line 645
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getLteRRCState(I)V

    .line 647
    :goto_19
    return-void
.end method

.method public blacklist getLteReleaseVersion(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 658
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 659
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 660
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getLteReleaseVersion(II)V

    goto :goto_19

    .line 663
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getLteReleaseVersion(I)V

    .line 665
    :goto_19
    return-void
.end method

.method public blacklist getLteScanDuration(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 677
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 678
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 679
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getLteScanDuration(II)V

    goto :goto_19

    .line 682
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getLteScanDuration(I)V

    .line 684
    :goto_19
    return-void
.end method

.method public blacklist getPOLCapability(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 695
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 696
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 697
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getPOLCapability(II)V

    goto :goto_19

    .line 700
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getPOLCapability(I)V

    .line 702
    :goto_19
    return-void
.end method

.method public blacklist getPlmnNameFromSE13Table(III)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "mcc"    # I
    .param p3, "mnc"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 713
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 714
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 715
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getPlmnNameFromSE13Table(IIII)V

    goto :goto_19

    .line 718
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getPlmnNameFromSE13Table(III)V

    .line 720
    :goto_19
    return-void
.end method

.method public blacklist getQamEnabled(IZ)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "ulOrDl"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 732
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 733
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 734
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getQamEnabled(IZI)V

    goto :goto_19

    .line 737
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getQamEnabled(IZ)V

    .line 739
    :goto_19
    return-void
.end method

.method public blacklist getRoamingEnable(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 751
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 752
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 753
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getRoamingEnable(III)V

    goto :goto_19

    .line 756
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getRoamingEnable(II)V

    .line 758
    :goto_19
    return-void
.end method

.method public blacklist getSignalStrengthWithWcdmaEcio(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 769
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 770
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 771
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getSignalStrengthWithWcdmaEcio(II)V

    goto :goto_19

    .line 774
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getSignalStrengthWithWcdmaEcio(I)V

    .line 776
    :goto_19
    return-void
.end method

.method public blacklist getSuggestedPlmnList(IIII)V
    .registers 12
    .param p1, "serial"    # I
    .param p2, "rat"    # I
    .param p3, "num"    # I
    .param p4, "timer"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 789
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 790
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 791
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v6, 0x0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-interface/range {v1 .. v6}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getSuggestedPlmnList(IIIII)V

    goto :goto_1d

    .line 794
    :cond_18
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3, p4}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getSuggestedPlmnList(IIII)V

    .line 796
    :goto_1d
    return-void
.end method

.method public blacklist getTOEInfo(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 807
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 808
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 809
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getTOEInfo(II)V

    goto :goto_19

    .line 812
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getTOEInfo(I)V

    .line 814
    :goto_19
    return-void
.end method

.method public blacklist getTm9Enabled(IZ)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "fddOrTdd"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 827
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 828
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 829
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getTm9Enabled(IZI)V

    goto :goto_19

    .line 832
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getTm9Enabled(IZ)V

    .line 834
    :goto_19
    return-void
.end method

.method public blacklist isEmpty()Z
    .registers 2

    .line 93
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public blacklist queryFemtoCellSystemSelectionMode(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 845
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 846
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 847
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->queryFemtoCellSystemSelectionMode(II)V

    goto :goto_19

    .line 850
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->queryFemtoCellSystemSelectionMode(I)V

    .line 852
    :goto_19
    return-void
.end method

.method public blacklist responseAcknowledgementMtk()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 102
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 103
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 104
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    invoke-interface {v0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->responseAcknowledgementMtk()V

    goto :goto_18

    .line 106
    :cond_13
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->responseAcknowledgementMtk()V

    .line 108
    :goto_18
    return-void
.end method

.method public blacklist selectFemtocell(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12
    .param p1, "serial"    # I
    .param p2, "operatorNumeric"    # Ljava/lang/String;
    .param p3, "act"    # Ljava/lang/String;
    .param p4, "csgId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 866
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 867
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 868
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v6, 0x0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-interface/range {v1 .. v6}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->selectFemtocell(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_1d

    .line 871
    :cond_18
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3, p4}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->selectFemtocell(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 873
    :goto_1d
    return-void
.end method

.method public blacklist set4x4MimoEnabled(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "enabled_bitmask"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 885
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 886
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 887
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->set4x4MimoEnabled(III)V

    goto :goto_19

    .line 890
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->set4x4MimoEnabled(II)V

    .line 892
    :goto_19
    return-void
.end method

.method public blacklist setAidl(Lcom/android/internal/telephony/HalVersion;Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;)Lcom/android/internal/telephony/HalVersion;
    .registers 8
    .param p1, "halVersion"    # Lcom/android/internal/telephony/HalVersion;
    .param p2, "network"    # Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    .line 46
    const-string v0, "MtkRadioExNetworkProxy"

    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    .line 47
    iput-object p2, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    .line 48
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mIsAidl:Z

    .line 51
    :try_start_9
    invoke-interface {p2}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->getInterfaceVersion()I

    move-result v1

    .line 52
    .local v1, "version":I
    nop

    .line 54
    sget-object v2, Lcom/mediatek/internal/telephony/MtkRIL;->RADIO_HAL_VERSION_MTK_4_0:Lcom/android/internal/telephony/HalVersion;

    .line 57
    .local v2, "newHalVersion":Lcom/android/internal/telephony/HalVersion;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "AIDL version="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", halVersion="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v3, v2}, Lcom/android/internal/telephony/HalVersion;->less(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v3

    if-eqz v3, :cond_3a

    .line 59
    iput-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;
    :try_end_3a
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_3a} :catch_3b

    .line 63
    .end local v1    # "version":I
    .end local v2    # "newHalVersion":Lcom/android/internal/telephony/HalVersion;
    :cond_3a
    goto :goto_52

    .line 61
    :catch_3b
    move-exception v1

    .line 62
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setAidl: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_52
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AIDL initialized mHalVersion="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    return-object v0
.end method

.method public blacklist setApcMode(IIII)V
    .registers 12
    .param p1, "serial"    # I
    .param p2, "mode"    # I
    .param p3, "reportMode"    # I
    .param p4, "interval"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 906
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 907
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 908
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v6, 0x0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-interface/range {v1 .. v6}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->setApcMode(IIIII)V

    goto :goto_1d

    .line 911
    :cond_18
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3, p4}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setApcMode(IIII)V

    .line 913
    :goto_1d
    return-void
.end method

.method public blacklist setBandPriorityList(I[I)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "bandPriList"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 925
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 926
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 927
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->setBandPriorityList(I[II)V

    .line 929
    return-void

    .line 932
    :cond_14
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 933
    .local v0, "intList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1b
    array-length v2, p2

    if-ge v1, v2, :cond_2a

    .line 934
    aget v2, p2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 933
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    .line 936
    .end local v1    # "i":I
    :cond_2a
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v1, p1, v0}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setBandPriorityList(ILjava/util/ArrayList;)V

    .line 937
    return-void
.end method

.method public blacklist setBgsrchDeltaSleepTimer(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "sleepDuration"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 949
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 950
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 951
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->setBgsrchDeltaSleepTimer(III)V

    goto :goto_19

    .line 954
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setBgsrchDeltaSleepTimer(II)V

    .line 956
    :goto_19
    return-void
.end method

.method public blacklist setCALinkEnableStatus(IZLjava/lang/String;I)V
    .registers 12
    .param p1, "serial"    # I
    .param p2, "status"    # Z
    .param p3, "bandsCombo"    # Ljava/lang/String;
    .param p4, "linkType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 973
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 974
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 975
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v6, 0x0

    move v2, p1

    move v3, p2

    move-object v4, p3

    move v5, p4

    invoke-interface/range {v1 .. v6}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->setCALinkEnableStatus(IZLjava/lang/String;II)V

    goto :goto_1d

    .line 978
    :cond_18
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3, p4}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setCALinkEnableStatus(IZLjava/lang/String;I)V

    .line 980
    :goto_1d
    return-void
.end method

.method public blacklist setCarrierAggregationMode(IIII)V
    .registers 12
    .param p1, "serial"    # I
    .param p2, "mode"    # I
    .param p3, "option"    # I
    .param p4, "linkType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 246
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 247
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 248
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v6, 0x0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-interface/range {v1 .. v6}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->setCarrierAggregationMode(IIIII)V

    goto :goto_1d

    .line 251
    :cond_18
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p4}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->disableAllCALinks(II)V

    .line 253
    :goto_1d
    return-void
.end method

.method public blacklist setDisable2G(IZ)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "mode"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 992
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 993
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 994
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->setDisable2G(IZI)V

    goto :goto_19

    .line 997
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setDisable2G(IZ)V

    .line 999
    :goto_19
    return-void
.end method

.method public blacklist setFemtoCellSystemSelectionMode(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "mode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1011
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 1012
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1013
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->setFemtoCellSystemSelectionMode(III)V

    goto :goto_19

    .line 1016
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setFemtoCellSystemSelectionMode(II)V

    .line 1018
    :goto_19
    return-void
.end method

.method public blacklist setLteBandEnableStatus(IIZ)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "bandId"    # I
    .param p3, "status"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1031
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 1032
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1033
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->setLteBandEnableStatus(IIZI)V

    goto :goto_19

    .line 1036
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setLteBandEnableStatus(IIZ)V

    .line 1038
    :goto_19
    return-void
.end method

.method public blacklist setLteBsrTimer(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "timer"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1050
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 1051
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1052
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->setLteBsrTimer(III)V

    goto :goto_19

    .line 1055
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setLteBsrTimer(II)V

    .line 1057
    :goto_19
    return-void
.end method

.method public blacklist setLteReleaseVersion(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "mode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1069
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 1070
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1071
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->setLteReleaseVersion(III)V

    goto :goto_19

    .line 1074
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setLteReleaseVersion(II)V

    .line 1076
    :goto_19
    return-void
.end method

.method public blacklist setLteScanDuration(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "duration"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1088
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 1089
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1090
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->setLteScanDuration(III)V

    goto :goto_19

    .line 1093
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setLteScanDuration(II)V

    .line 1095
    :goto_19
    return-void
.end method

.method public blacklist setNROption(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "option"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1107
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 1108
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1109
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->setNROption(III)V

    goto :goto_19

    .line 1112
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setNROption(II)V

    .line 1114
    :goto_19
    return-void
.end method

.method public blacklist setNetworkSelectionModeManualWithAct(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12
    .param p1, "serial"    # I
    .param p2, "operatorNumeric"    # Ljava/lang/String;
    .param p3, "act"    # Ljava/lang/String;
    .param p4, "mode"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1130
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 1131
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 1132
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v6, 0x0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-interface/range {v1 .. v6}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->setNetworkSelectionModeManualWithAct(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_1d

    .line 1135
    :cond_18
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3, p4}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setNetworkSelectionModeManualWithAct(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1137
    :goto_1d
    return-void
.end method

.method public blacklist setNrBandMode(ILjava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .registers 22
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1153
    .local p2, "saEnable":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .local p3, "saDisable":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .local p4, "nsaEnable":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    .local p5, "nsaDisable":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_9

    return-void

    .line 1154
    :cond_9
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v1

    if-eqz v1, :cond_9c

    .line 1156
    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [I

    .line 1157
    .local v1, "saEnableList":[I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_16
    invoke-virtual/range {p2 .. p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_2d

    .line 1158
    move-object/from16 v10, p2

    invoke-virtual {v10, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v1, v2

    .line 1157
    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    :cond_2d
    move-object/from16 v10, p2

    .line 1162
    .end local v2    # "i":I
    invoke-virtual/range {p3 .. p3}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v9, v2, [I

    .line 1163
    .local v9, "saDisableList":[I
    const/4 v2, 0x0

    .restart local v2    # "i":I
    :goto_36
    invoke-virtual/range {p3 .. p3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_4d

    .line 1164
    move-object/from16 v11, p3

    invoke-virtual {v11, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v9, v2

    .line 1163
    add-int/lit8 v2, v2, 0x1

    goto :goto_36

    :cond_4d
    move-object/from16 v11, p3

    .line 1168
    .end local v2    # "i":I
    invoke-virtual/range {p4 .. p4}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v12, v2, [I

    .line 1169
    .local v12, "nsaEnableList":[I
    const/4 v2, 0x0

    .restart local v2    # "i":I
    :goto_56
    invoke-virtual/range {p4 .. p4}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_6d

    .line 1170
    move-object/from16 v13, p4

    invoke-virtual {v13, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v12, v2

    .line 1169
    add-int/lit8 v2, v2, 0x1

    goto :goto_56

    :cond_6d
    move-object/from16 v13, p4

    .line 1173
    .end local v2    # "i":I
    invoke-virtual/range {p5 .. p5}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v14, v2, [I

    .line 1174
    .local v14, "nsaDisableList":[I
    const/4 v2, 0x0

    .restart local v2    # "i":I
    :goto_76
    invoke-virtual/range {p5 .. p5}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_8d

    .line 1175
    move-object/from16 v15, p5

    invoke-virtual {v15, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v14, v2

    .line 1174
    add-int/lit8 v2, v2, 0x1

    goto :goto_76

    :cond_8d
    move-object/from16 v15, p5

    .line 1177
    .end local v2    # "i":I
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v8, 0x0

    move/from16 v3, p1

    move-object v4, v1

    move-object v5, v9

    move-object v6, v12

    move-object v7, v14

    invoke-interface/range {v2 .. v8}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->setNrBandMode(I[I[I[I[II)V

    .line 1179
    .end local v1    # "saEnableList":[I
    .end local v9    # "saDisableList":[I
    .end local v12    # "nsaEnableList":[I
    .end local v14    # "nsaDisableList":[I
    goto :goto_b3

    .line 1180
    :cond_9c
    move-object/from16 v10, p2

    move-object/from16 v11, p3

    move-object/from16 v13, p4

    move-object/from16 v15, p5

    iget-object v4, v0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    move/from16 v5, p1

    move-object/from16 v6, p2

    move-object/from16 v7, p3

    move-object/from16 v8, p4

    move-object/from16 v9, p5

    invoke-interface/range {v4 .. v9}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setNrBandMode(ILjava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 1182
    :goto_b3
    return-void
.end method

.method public blacklist setPOLEntry(IILjava/lang/String;I)V
    .registers 12
    .param p1, "serial"    # I
    .param p2, "index"    # I
    .param p3, "numeric"    # Ljava/lang/String;
    .param p4, "nAct"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1196
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 1197
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 1198
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v6, 0x0

    move v2, p1

    move v3, p2

    move-object v4, p3

    move v5, p4

    invoke-interface/range {v1 .. v6}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->setPOLEntry(IILjava/lang/String;II)V

    goto :goto_1d

    .line 1201
    :cond_18
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3, p4}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setPOLEntry(IILjava/lang/String;I)V

    .line 1203
    :goto_1d
    return-void
.end method

.method public blacklist setQamEnabled(IZZ)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "ulOrDl"    # Z
    .param p3, "enabled"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1216
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 1217
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1218
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->setQamEnabled(IZZI)V

    goto :goto_19

    .line 1221
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setQamEnabled(IZZ)V

    .line 1223
    :goto_19
    return-void
.end method

.method public blacklist setRoamingEnable(I[I)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "config"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1343
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 1344
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1345
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->setRoamingEnable(I[II)V

    .line 1347
    return-void

    .line 1350
    :cond_14
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 1351
    .local v0, "intList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1b
    array-length v2, p2

    if-ge v1, v2, :cond_2a

    .line 1352
    aget v2, p2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1351
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    .line 1354
    .end local v1    # "i":I
    :cond_2a
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v1, p1, v0}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setRoamingEnable(ILjava/util/ArrayList;)V

    .line 1355
    return-void
.end method

.method public blacklist setSearchRat(I[I)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "rat"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1236
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 1237
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1238
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->setSearchRat(I[II)V

    .line 1240
    return-void

    .line 1243
    :cond_14
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 1244
    .local v0, "intList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1b
    array-length v2, p2

    if-ge v1, v2, :cond_2a

    .line 1245
    aget v2, p2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1244
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    .line 1247
    .end local v1    # "i":I
    :cond_2a
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v1, p1, v0}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setSearchRat(ILjava/util/ArrayList;)V

    .line 1248
    return-void
.end method

.method public blacklist setSearchStoredFreqInfo(IIII[I)V
    .registers 14
    .param p1, "serial"    # I
    .param p2, "operation"    # I
    .param p3, "plmn_id"    # I
    .param p4, "rat"    # I
    .param p5, "freq"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1265
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 1266
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 1267
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v7, 0x0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    invoke-interface/range {v1 .. v7}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->setSearchStoredFreqInfo(IIII[II)V

    .line 1269
    return-void

    .line 1272
    :cond_19
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p5

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 1273
    .local v0, "intList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_20
    array-length v2, p5

    if-ge v1, v2, :cond_2f

    .line 1274
    aget v2, p5, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1273
    add-int/lit8 v1, v1, 0x1

    goto :goto_20

    .line 1276
    .end local v1    # "i":I
    :cond_2f
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move-object v7, v0

    invoke-interface/range {v2 .. v7}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setSearchStoredFreqInfo(IIIILjava/util/ArrayList;)V

    .line 1277
    return-void
.end method

.method public blacklist setServiceStateToModem(IIIIIII)V
    .registers 27
    .param p1, "serial"    # I
    .param p2, "voiceRegState"    # I
    .param p3, "dataRegState"    # I
    .param p4, "voiceRoamingType"    # I
    .param p5, "dataRoamingType"    # I
    .param p6, "rilVoiceRegState"    # I
    .param p7, "rilDataRegState"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1296
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_9

    return-void

    .line 1297
    :cond_9
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v1

    if-eqz v1, :cond_24

    .line 1298
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v10, 0x0

    move/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    invoke-interface/range {v2 .. v10}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->setServiceStateToModem(IIIIIIII)V

    goto :goto_37

    .line 1302
    :cond_24
    iget-object v11, v0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    move/from16 v12, p1

    move/from16 v13, p2

    move/from16 v14, p3

    move/from16 v15, p4

    move/from16 v16, p5

    move/from16 v17, p6

    move/from16 v18, p7

    invoke-interface/range {v11 .. v18}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setServiceStateToModem(IIIIIII)V

    .line 1305
    :goto_37
    return-void
.end method

.method public blacklist setTm9Enabled(IZZ)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "fddOrTdd"    # Z
    .param p3, "enabled"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1318
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 1319
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 1320
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mNetworkProxyMtk:Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetwork;->setTm9Enabled(IZZI)V

    goto :goto_19

    .line 1323
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setTm9Enabled(IZZ)V

    .line 1325
    :goto_19
    return-void
.end method
