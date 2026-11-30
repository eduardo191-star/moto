.class public Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;
.super Lcom/mediatek/internal/telephony/MtkRadioExServiceProxy;
.source "MtkRadioExModemProxy.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "MtkRadioExModemProxy"


# instance fields
.field private volatile blacklist mModemProxyMtk:Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 33
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkRadioExServiceProxy;-><init>()V

    .line 35
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mModemProxyMtk:Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;

    return-void
.end method


# virtual methods
.method public blacklist clear()V
    .registers 2

    .line 83
    sget-object v0, Lcom/mediatek/internal/telephony/MtkRIL;->RADIO_HAL_VERSION_MTK_UNKNOWN:Lcom/android/internal/telephony/HalVersion;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    .line 84
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    .line 85
    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mModemProxyMtk:Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;

    .line 86
    return-void
.end method

.method public blacklist getAidl()Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;
    .registers 2

    .line 75
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mModemProxyMtk:Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;

    return-object v0
.end method

.method public blacklist getEngineeringModeInfo(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "index"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 291
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 292
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 293
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mModemProxyMtk:Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;->getEngineeringModeInfo(III)V

    goto :goto_19

    .line 296
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->getEngineeringModeInfo(II)V

    .line 298
    :goto_19
    return-void
.end method

.method public blacklist isEmpty()Z
    .registers 2

    .line 94
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mModemProxyMtk:Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public blacklist modifyModemType(III)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "applyType"    # I
    .param p3, "modemType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 119
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 120
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 121
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mModemProxyMtk:Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;->modifyModemType(IIII)V

    goto :goto_19

    .line 124
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->modifyModemType(III)V

    .line 126
    :goto_19
    return-void
.end method

.method public blacklist registerCellQltyReport(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 21
    .param p1, "serial"    # I
    .param p2, "registerQuality"    # Ljava/lang/String;
    .param p3, "type"    # Ljava/lang/String;
    .param p4, "thresholdValues"    # Ljava/lang/String;
    .param p5, "triggerTime"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 274
    move-object v0, p0

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_8

    return-void

    .line 275
    :cond_8
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isAidl()Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 276
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mModemProxyMtk:Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;

    const/4 v8, 0x0

    move/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    invoke-interface/range {v2 .. v8}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;->registerCellQltyReport(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_2e

    .line 279
    :cond_1f
    iget-object v9, v0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    move/from16 v10, p1

    move-object/from16 v11, p2

    move-object/from16 v12, p3

    move-object/from16 v13, p4

    move-object/from16 v14, p5

    invoke-interface/range {v9 .. v14}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->registerCellQltyReport(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 282
    :goto_2e
    return-void
.end method

.method public blacklist responseAcknowledgementMtk()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 163
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 164
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 165
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mModemProxyMtk:Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;

    invoke-interface {v0}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;->responseAcknowledgementMtk()V

    goto :goto_18

    .line 167
    :cond_13
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->responseAcknowledgementMtk()V

    .line 169
    :goto_18
    return-void
.end method

.method public blacklist restartRILD(I)V
    .registers 4
    .param p1, "serial"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 134
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 135
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 136
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mModemProxyMtk:Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;->restartRILD(II)V

    goto :goto_19

    .line 138
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->restartRILD(I)V

    .line 140
    :goto_19
    return-void
.end method

.method public blacklist sendRequestRaw(I[B)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "data"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 172
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 173
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 174
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mModemProxyMtk:Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;->sendRequestRaw(I[BI)V

    goto :goto_1d

    .line 177
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    .line 178
    invoke-static {p2}, Lcom/android/internal/telephony/RILUtils;->primitiveArrayToArrayList([B)Ljava/util/ArrayList;

    move-result-object v1

    .line 177
    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->sendRequestRaw(ILjava/util/ArrayList;)V

    .line 180
    :goto_1d
    return-void
.end method

.method public blacklist sendRequestStrings(I[Ljava/lang/String;)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "strings"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 183
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 184
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 185
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mModemProxyMtk:Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;->sendRequestStrings(I[Ljava/lang/String;I)V

    goto :goto_22

    .line 188
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    new-instance v1, Ljava/util/ArrayList;

    .line 189
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 188
    invoke-interface {v0, p1, v1}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->sendRequestStrings(ILjava/util/ArrayList;)V

    .line 191
    :goto_22
    return-void
.end method

.method public blacklist sendSarIndicator(IILjava/lang/String;)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "sarCmdType"    # I
    .param p3, "sarParameter"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 195
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 196
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 197
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mModemProxyMtk:Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;->sendSarIndicator(IILjava/lang/String;I)V

    goto :goto_19

    .line 200
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->sendSarIndicator(IILjava/lang/String;)V

    .line 202
    :goto_19
    return-void
.end method

.method public blacklist sendWifiAssociated(ILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .registers 19
    .param p1, "serial"    # I
    .param p2, "ifName"    # Ljava/lang/String;
    .param p3, "associated"    # Z
    .param p4, "ssid"    # Ljava/lang/String;
    .param p5, "apMac"    # Ljava/lang/String;
    .param p6, "mtuSize"    # I
    .param p7, "ueMac"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 247
    move-object v0, p0

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_8

    return-void

    .line 248
    :cond_8
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isAidl()Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 249
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mModemProxyMtk:Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;

    const/4 v10, 0x0

    move v3, p1

    move-object v4, p2

    move v5, p3

    move-object v6, p4

    move-object/from16 v7, p5

    move/from16 v8, p6

    move-object/from16 v9, p7

    invoke-interface/range {v2 .. v10}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;->sendWifiAssociated(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V

    goto :goto_2c

    .line 252
    :cond_1f
    iget-object v3, v0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    move v4, p1

    move-object v5, p2

    move v6, p3

    move-object v7, p4

    move-object/from16 v8, p5

    move/from16 v9, p6

    invoke-interface/range {v3 .. v9}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->sendWifiAssociated(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;I)V

    .line 255
    :goto_2c
    return-void
.end method

.method public blacklist sendWifiEnabled(ILjava/lang/String;I)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "ifName"    # Ljava/lang/String;
    .param p3, "isWifiEnabled"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 236
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 237
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 238
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mModemProxyMtk:Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;->sendWifiEnabled(ILjava/lang/String;II)V

    goto :goto_19

    .line 241
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->sendWifiEnabled(ILjava/lang/String;I)V

    .line 243
    :goto_19
    return-void
.end method

.method public blacklist sendWifiIpAddress(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .registers 36
    .param p1, "serial"    # I
    .param p2, "ifName"    # Ljava/lang/String;
    .param p3, "ipv4Addr"    # Ljava/lang/String;
    .param p4, "ipv6Addr"    # Ljava/lang/String;
    .param p5, "ipv4PrefixLen"    # I
    .param p6, "ipv6PrefixLen"    # I
    .param p7, "ipv4Gateway"    # Ljava/lang/String;
    .param p8, "ipv6Gateway"    # Ljava/lang/String;
    .param p9, "dnsCount"    # I
    .param p10, "dnsAddresses"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 260
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_9

    return-void

    .line 261
    :cond_9
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isAidl()Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 262
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mModemProxyMtk:Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;

    const/4 v13, 0x0

    move/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move/from16 v11, p9

    move-object/from16 v12, p10

    invoke-interface/range {v2 .. v13}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;->sendWifiIpAddress(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ILjava/lang/String;I)V

    goto :goto_43

    .line 266
    :cond_2a
    iget-object v14, v0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    move/from16 v15, p1

    move-object/from16 v16, p2

    move-object/from16 v17, p3

    move-object/from16 v18, p4

    move/from16 v19, p5

    move/from16 v20, p6

    move-object/from16 v21, p7

    move-object/from16 v22, p8

    move/from16 v23, p9

    move-object/from16 v24, p10

    invoke-interface/range {v14 .. v24}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->sendWifiIpAddress(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 270
    :goto_43
    return-void
.end method

.method public blacklist setAidl(Lcom/android/internal/telephony/HalVersion;Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;)Lcom/android/internal/telephony/HalVersion;
    .registers 8
    .param p1, "halVersion"    # Lcom/android/internal/telephony/HalVersion;
    .param p2, "modem"    # Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;

    .line 47
    const-string v0, "MtkRadioExModemProxy"

    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    .line 48
    iput-object p2, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mModemProxyMtk:Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;

    .line 49
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mIsAidl:Z

    .line 52
    :try_start_9
    invoke-interface {p2}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;->getInterfaceVersion()I

    move-result v1

    .line 53
    .local v1, "version":I
    nop

    .line 55
    sget-object v2, Lcom/mediatek/internal/telephony/MtkRIL;->RADIO_HAL_VERSION_MTK_4_0:Lcom/android/internal/telephony/HalVersion;

    .line 58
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

    .line 59
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v3, v2}, Lcom/android/internal/telephony/HalVersion;->less(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v3

    if-eqz v3, :cond_3a

    .line 60
    iput-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;
    :try_end_3a
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_3a} :catch_3b

    .line 64
    .end local v1    # "version":I
    .end local v2    # "newHalVersion":Lcom/android/internal/telephony/HalVersion;
    :cond_3a
    goto :goto_52

    .line 62
    :catch_3b
    move-exception v1

    .line 63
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

    .line 66
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_52
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AIDL initialized mHalVersion="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mHalVersion:Lcom/android/internal/telephony/HalVersion;

    return-object v0
.end method

.method public blacklist setModemPower(IZ)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "isOn"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 104
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 105
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 106
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mModemProxyMtk:Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;->setModemPower(IZI)V

    goto :goto_19

    .line 108
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setModemPower(IZ)V

    .line 110
    :goto_19
    return-void
.end method

.method public blacklist setTrm(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "mode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 149
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 150
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 151
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mModemProxyMtk:Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;->setTrm(III)V

    goto :goto_19

    .line 153
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setTrm(II)V

    .line 155
    :goto_19
    return-void
.end method

.method public blacklist setTxPower(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "power"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 205
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 206
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 207
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mModemProxyMtk:Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;->setTxPower(III)V

    goto :goto_19

    .line 210
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setTxPower(II)V

    .line 212
    :goto_19
    return-void
.end method

.method public blacklist setTxPowerStatus(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "enable"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 215
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 216
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 217
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mModemProxyMtk:Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;->setTxPowerStatus(III)V

    goto :goto_19

    .line 220
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setTxPowerStatus(II)V

    .line 222
    :goto_19
    return-void
.end method

.method public blacklist setVendorSetting(IILjava/lang/String;)V
    .registers 6
    .param p1, "serial"    # I
    .param p2, "setting"    # I
    .param p3, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 225
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 226
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 227
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mModemProxyMtk:Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, p3, v1}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;->setVendorSetting(IILjava/lang/String;I)V

    goto :goto_19

    .line 230
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2, p3}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->setVendorSetting(IILjava/lang/String;)V

    .line 232
    :goto_19
    return-void
.end method

.method public blacklist triggerModeSwitchByEcc(II)V
    .registers 5
    .param p1, "serial"    # I
    .param p2, "mode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 307
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 308
    :cond_7
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->isAidl()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 309
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mModemProxyMtk:Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModem;->triggerModeSwitchByEcc(III)V

    goto :goto_19

    .line 312
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemProxy;->mRadioProxyMtk:Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;

    invoke-interface {v0, p1, p2}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioEx;->triggerModeSwitchByEcc(II)V

    .line 314
    :goto_19
    return-void
.end method
