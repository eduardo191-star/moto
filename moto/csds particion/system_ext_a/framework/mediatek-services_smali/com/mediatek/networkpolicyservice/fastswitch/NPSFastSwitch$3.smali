.class Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch$3;
.super Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchServiceListener;
.source "NPSFastSwitch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 190
    invoke-direct {p0}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchServiceListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onFastSwitchInfoNotify(Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;)V
    .registers 18
    .param p1, "info"    # Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;

    .line 197
    move-object/from16 v1, p1

    const-string v0, ""

    .line 198
    .local v0, "str":Ljava/lang/String;
    const/4 v2, 0x0

    .line 199
    .local v2, "fi":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    iget v3, v1, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mAction:I

    .line 200
    .local v3, "act":I
    iget v4, v1, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mNetworkType:I

    .line 201
    .local v4, "net":I
    iget v5, v1, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mMonitorState:I

    .line 202
    .local v5, "sta":I
    iget v6, v1, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mMonitorSensitivity:I

    .line 203
    .local v6, "sen":I
    iget v7, v1, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mLocalLinkQuality:I

    .line 204
    .local v7, "llq":I
    iget v8, v1, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mFullLinkQuality:I

    .line 205
    .local v8, "flq":I
    iget v9, v1, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mSignalStrength:I

    .line 206
    .local v9, "ss":I
    new-instance v10, Landroid/os/Bundle;

    invoke-direct {v10}, Landroid/os/Bundle;-><init>()V

    .line 208
    .local v10, "b":Landroid/os/Bundle;
    iget-object v11, v1, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mStringValues:[Ljava/lang/String;

    const/4 v12, 0x1

    if-eqz v11, :cond_a6

    .line 209
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_1e
    iget-object v13, v1, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mStringValues:[Ljava/lang/String;

    array-length v13, v13

    if-ge v11, v13, :cond_a4

    .line 210
    iget-object v13, v1, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mStringValues:[Ljava/lang/String;

    aget-object v13, v13, v11

    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_a0

    .line 211
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    iget-object v14, v1, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mStringValues:[Ljava/lang/String;

    aget-object v14, v14, v11

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 212
    iget-object v13, v1, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mStringValues:[Ljava/lang/String;

    aget-object v13, v13, v11

    const-string v14, ":"

    invoke-virtual {v13, v14}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    .line 213
    .local v13, "kv":[Ljava/lang/String;
    array-length v14, v13

    const/4 v15, 0x2

    if-eq v14, v15, :cond_75

    .line 214
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "onFastSwitchInfoNotify: s["

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, "]: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    iget-object v15, v1, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mStringValues:[Ljava/lang/String;

    aget-object v15, v15, v11

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$smloge(Ljava/lang/String;)V

    goto :goto_a0

    .line 216
    :cond_75
    const/4 v14, 0x0

    aget-object v15, v13, v14

    invoke-static {v15}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v15

    if-nez v15, :cond_86

    .line 217
    aget-object v14, v13, v14

    aget-object v15, v13, v12

    invoke-virtual {v10, v14, v15}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_a0

    .line 219
    :cond_86
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "onFastSwitchInfoNotify: kv: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    iget-object v15, v1, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mStringValues:[Ljava/lang/String;

    aget-object v15, v15, v11

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$smloge(Ljava/lang/String;)V

    .line 209
    .end local v13    # "kv":[Ljava/lang/String;
    :cond_a0
    :goto_a0
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_1e

    :cond_a4
    move-object v11, v0

    goto :goto_a7

    .line 208
    .end local v11    # "i":I
    :cond_a6
    move-object v11, v0

    .line 226
    .end local v0    # "str":Ljava/lang/String;
    .local v11, "str":Ljava/lang/String;
    :goto_a7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "onFastSwitchInfoNotify: act: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, ", net: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, ", sta: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, ", sen: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, ", llq: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, ", flq: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, ", ss: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, ", ver: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, "platformcapability"

    .line 228
    invoke-virtual {v10, v13}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, ", pid: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, "apkpid"

    .line 229
    invoke-virtual {v10, v13}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, ", ifname: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, "interfacename"

    .line 230
    invoke-virtual {v10, v13}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, ", info.mStringValues: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 226
    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$smlogi(Ljava/lang/String;)V

    .line 232
    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsIFastSwitchListenerLock()Ljava/lang/Object;

    move-result-object v13

    monitor-enter v13

    .line 233
    :try_start_138
    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsIFastSwitchListenerRemoteCallbackList()Landroid/os/RemoteCallbackList;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    move v14, v0

    .line 234
    .local v14, "n":I
    if-ge v14, v12, :cond_14a

    .line 235
    const-string v0, "[FastSwitch]: onFastSwitchInfoNotify, No IFastSwitchListener"

    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$smloge(Ljava/lang/String;)V

    .line 236
    monitor-exit v13

    return-void

    .line 239
    :cond_14a
    packed-switch v3, :pswitch_data_202

    .line 260
    new-instance v0, Ljava/lang/StringBuilder;

    goto/16 :goto_1e1

    .line 257
    :pswitch_151
    new-instance v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    invoke-direct {v0, v4, v3, v10}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IILandroid/os/Bundle;)V

    .line 258
    .end local v2    # "fi":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .local v0, "fi":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    move-object v2, v0

    goto :goto_17a

    .line 253
    .end local v0    # "fi":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .restart local v2    # "fi":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    :pswitch_158
    new-instance v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    invoke-direct {v0, v4, v3, v9, v10}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IIILandroid/os/Bundle;)V

    .line 254
    .end local v2    # "fi":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .restart local v0    # "fi":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    move-object v2, v0

    goto :goto_17a

    .line 250
    .end local v0    # "fi":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .restart local v2    # "fi":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    :pswitch_15f
    new-instance v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    invoke-direct {v0, v4, v3, v8, v10}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IIILandroid/os/Bundle;)V

    .line 251
    .end local v2    # "fi":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .restart local v0    # "fi":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    move-object v2, v0

    goto :goto_17a

    .line 247
    .end local v0    # "fi":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .restart local v2    # "fi":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    :pswitch_166
    new-instance v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    invoke-direct {v0, v4, v3, v7, v10}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IIILandroid/os/Bundle;)V

    .line 248
    .end local v2    # "fi":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .restart local v0    # "fi":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    move-object v2, v0

    goto :goto_17a

    .line 244
    .end local v0    # "fi":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .restart local v2    # "fi":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    :pswitch_16d
    new-instance v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    invoke-direct {v0, v4, v3, v6, v10}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IIILandroid/os/Bundle;)V

    .line 245
    .end local v2    # "fi":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .restart local v0    # "fi":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    move-object v2, v0

    goto :goto_17a

    .line 241
    .end local v0    # "fi":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .restart local v2    # "fi":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    :pswitch_174
    new-instance v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    invoke-direct {v0, v4, v3, v5, v10}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;-><init>(IIILandroid/os/Bundle;)V
    :try_end_179
    .catchall {:try_start_138 .. :try_end_179} :catchall_1fe

    .line 242
    .end local v2    # "fi":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .restart local v0    # "fi":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    move-object v2, v0

    .line 266
    .end local v0    # "fi":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .restart local v2    # "fi":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    :goto_17a
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_17b
    if-ge v0, v14, :cond_1d7

    .line 267
    :try_start_17d
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "[FastSwitch]: onFastSwitchInfoNotify: "

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v15, ":"

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v15, ": "

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsIFastSwitchListenerRemoteCallbackList()Landroid/os/RemoteCallbackList;

    move-result-object v15

    .line 268
    invoke-virtual {v15, v0}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v15

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 267
    invoke-static {v12}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$smlogd(Ljava/lang/String;)V

    .line 269
    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsIFastSwitchListenerRemoteCallbackList()Landroid/os/RemoteCallbackList;

    move-result-object v12

    invoke-virtual {v12, v0}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v12

    check-cast v12, Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;

    .line 270
    invoke-interface {v12, v2}, Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener;->onFastSwitchInfoNotify(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V
    :try_end_1bc
    .catch Landroid/os/RemoteException; {:try_start_17d .. :try_end_1bc} :catch_1bf
    .catchall {:try_start_17d .. :try_end_1bc} :catchall_1fe

    .line 266
    add-int/lit8 v0, v0, 0x1

    goto :goto_17b

    .line 272
    .end local v0    # "i":I
    :catch_1bf
    move-exception v0

    .line 273
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_1c0
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "onFastSwitchInfoNotify fail: "

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$smloge(Ljava/lang/String;)V

    goto :goto_1d8

    .line 274
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_1d7
    nop

    .line 275
    :goto_1d8
    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsIFastSwitchListenerRemoteCallbackList()Landroid/os/RemoteCallbackList;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 276
    .end local v14    # "n":I
    monitor-exit v13

    .line 277
    return-void

    .line 260
    .restart local v14    # "n":I
    :goto_1e1
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "[FastSwitch]: onFastSwitchInfoNotify, unsupported action:"

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$smloge(Ljava/lang/String;)V

    .line 261
    invoke-static {}, Lcom/mediatek/networkpolicyservice/fastswitch/NPSFastSwitch;->-$$Nest$sfgetsIFastSwitchListenerRemoteCallbackList()Landroid/os/RemoteCallbackList;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 262
    monitor-exit v13

    return-void

    .line 276
    .end local v14    # "n":I
    :catchall_1fe
    move-exception v0

    monitor-exit v13
    :try_end_200
    .catchall {:try_start_1c0 .. :try_end_200} :catchall_1fe

    throw v0

    nop

    :pswitch_data_202
    .packed-switch 0x65
        :pswitch_174
        :pswitch_16d
        :pswitch_166
        :pswitch_15f
        :pswitch_158
        :pswitch_151
    .end packed-switch
.end method
