.class Lcom/mediatek/networkpolicymanager/NetworkPolicyManager$2;
.super Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener$Stub;
.source "NetworkPolicyManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->getIFastSwitchListener()Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener$Stub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 843
    iput-object p1, p0, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager$2;->this$0:Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    invoke-direct {p0}, Lcom/mediatek/networkpolicymanager/fastswitch/IFastSwitchListener$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onFastSwitchInfoNotify(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V
    .registers 22
    .param p1, "info"    # Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 852
    move-object/from16 v1, p0

    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getAction()I

    move-result v2

    .line 853
    .local v2, "act":I
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getNetworkType()I

    move-result v3

    .line 854
    .local v3, "net":I
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getMonitorState()I

    move-result v4

    .line 855
    .local v4, "sta":I
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getMonitorSensitivity()I

    move-result v5

    .line 856
    .local v5, "sen":I
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getLocalLinkQuality()I

    move-result v6

    .line 857
    .local v6, "llq":I
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getFullLinkQuality()I

    move-result v7

    .line 858
    .local v7, "flq":I
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getSignalStrength()I

    move-result v8

    .line 859
    .local v8, "ss":I
    invoke-virtual/range {p1 .. p1}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getBundle()Landroid/os/Bundle;

    move-result-object v9

    .line 860
    .local v9, "b":Landroid/os/Bundle;
    if-nez v9, :cond_2a

    .line 861
    const-string v0, "[FastSwitch]: onFastSwitchInfoNotify, b is null"

    invoke-static {v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$smloge(Ljava/lang/String;)V

    .line 862
    return-void

    .line 864
    :cond_2a
    const-string v0, "platformcapability"

    invoke-virtual {v9, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_39

    .line 865
    const-string v0, "platformcapability"

    invoke-virtual {v9, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_3b

    :cond_39
    const-string v0, ""

    :goto_3b
    move-object v10, v0

    .line 866
    .local v10, "c":Ljava/lang/String;
    const-string v0, "apkpid"

    invoke-virtual {v9, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4b

    .line 867
    const-string v0, "apkpid"

    invoke-virtual {v9, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_4d

    :cond_4b
    const-string v0, ""

    :goto_4d
    move-object v11, v0

    .line 868
    .local v11, "apid":Ljava/lang/String;
    const-string v0, "interfacename"

    invoke-virtual {v9, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5d

    .line 869
    const-string v0, "interfacename"

    invoke-virtual {v9, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5f

    :cond_5d
    const-string v0, ""

    :goto_5f
    move-object v12, v0

    .line 871
    .local v12, "ifname":Ljava/lang/String;
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_37b

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_37b

    .line 872
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7c

    move-object/from16 v18, v10

    move-object/from16 v16, v11

    move-object/from16 v17, v12

    move-object/from16 v11, p1

    goto/16 :goto_383

    .line 878
    :cond_7c
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsINOSListenerLock()Ljava/lang/Object;

    move-result-object v13

    monitor-enter v13

    .line 879
    :try_start_81
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsINOSListenerRemoteCallbackList()Landroid/os/RemoteCallbackList;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0
    :try_end_89
    .catchall {:try_start_81 .. :try_end_89} :catchall_36e

    move v14, v0

    .line 880
    .local v14, "n":I
    const/4 v0, 0x1

    if-ge v14, v0, :cond_9f

    .line 881
    :try_start_8d
    const-string v0, "[FastSwitch]: onFastSwitchInfoNotify, No INOSListener, Need check who registerIFastSwitchListener"

    invoke-static {v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$smloge(Ljava/lang/String;)V

    .line 883
    monitor-exit v13
    :try_end_93
    .catchall {:try_start_8d .. :try_end_93} :catchall_94

    return-void

    .line 980
    .end local v14    # "n":I
    :catchall_94
    move-exception v0

    move-object/from16 v18, v10

    move-object/from16 v16, v11

    move-object/from16 v17, v12

    move-object/from16 v11, p1

    goto/16 :goto_377

    .line 886
    .restart local v14    # "n":I
    :cond_9f
    :try_start_9f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "[FastSwitch]: onFastSwitchInfoNotify, action:"

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v15, ", reportCapability:"

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v15, ", ifname:"

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v15, ", apid:"

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v15, ", net:"

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_da
    .catchall {:try_start_9f .. :try_end_da} :catchall_36e

    move-object v15, v0

    .line 892
    .local v15, "pfx":Ljava/lang/String;
    packed-switch v2, :pswitch_data_3b4

    .line 966
    move-object/from16 v18, v10

    move-object/from16 v16, v11

    move-object/from16 v17, v12

    move-object/from16 v11, p1

    .end local v10    # "c":Ljava/lang/String;
    .end local v11    # "apid":Ljava/lang/String;
    .end local v12    # "ifname":Ljava/lang/String;
    .local v16, "apid":Ljava/lang/String;
    .local v17, "ifname":Ljava/lang/String;
    .local v18, "c":Ljava/lang/String;
    :try_start_e6
    new-instance v0, Ljava/lang/StringBuilder;
    :try_end_e8
    .catch Landroid/os/RemoteException; {:try_start_e6 .. :try_end_e8} :catch_320
    .catch Ljava/lang/Exception; {:try_start_e6 .. :try_end_e8} :catch_31e
    .catchall {:try_start_e6 .. :try_end_e8} :catchall_379

    goto/16 :goto_322

    .line 944
    .end local v16    # "apid":Ljava/lang/String;
    .end local v17    # "ifname":Ljava/lang/String;
    .end local v18    # "c":Ljava/lang/String;
    .restart local v10    # "c":Ljava/lang/String;
    .restart local v11    # "apid":Ljava/lang/String;
    .restart local v12    # "ifname":Ljava/lang/String;
    :pswitch_ea
    :try_start_ea
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0
    :try_end_f3
    .catch Landroid/os/RemoteException; {:try_start_ea .. :try_end_f3} :catch_1da
    .catch Ljava/lang/Exception; {:try_start_ea .. :try_end_f3} :catch_1cf
    .catchall {:try_start_ea .. :try_end_f3} :catchall_36e

    move-object/from16 v16, v11

    .end local v11    # "apid":Ljava/lang/String;
    .restart local v16    # "apid":Ljava/lang/String;
    :try_start_f5
    const-string v11, ", General report:"

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v11, "parmactext"

    .line 945
    invoke-virtual {v9, v11}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 944
    invoke-static {v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$smlogi(Ljava/lang/String;)V

    .line 946
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_10d
    if-ge v0, v14, :cond_1ac

    .line 947
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsINOSListenerRemoteCallbackList()Landroid/os/RemoteCallbackList;

    move-result-object v11

    .line 948
    invoke-virtual {v11, v0}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v11

    check-cast v11, Lcom/mediatek/networkpolicymanager/INOSListener;
    :try_end_119
    .catch Landroid/os/RemoteException; {:try_start_f5 .. :try_end_119} :catch_1c6
    .catch Ljava/lang/Exception; {:try_start_f5 .. :try_end_119} :catch_1bd
    .catchall {:try_start_f5 .. :try_end_119} :catchall_1b4

    .line 949
    .local v11, "l":Lcom/mediatek/networkpolicymanager/INOSListener;
    move-object/from16 v17, v12

    .end local v12    # "ifname":Ljava/lang/String;
    .restart local v17    # "ifname":Ljava/lang/String;
    :try_start_11b
    const-string v12, "errorreason"

    invoke-virtual {v9, v12}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v12
    :try_end_121
    .catch Landroid/os/RemoteException; {:try_start_11b .. :try_end_121} :catch_1a5
    .catch Ljava/lang/Exception; {:try_start_11b .. :try_end_121} :catch_19e
    .catchall {:try_start_11b .. :try_end_121} :catchall_197

    if-eqz v12, :cond_147

    :try_start_123
    const-string v12, "errorreason"

    .line 950
    invoke-virtual {v9, v12}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_147

    .line 952
    const-string v12, "errorreason"

    invoke-virtual {v9, v12}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12
    :try_end_131
    .catch Landroid/os/RemoteException; {:try_start_123 .. :try_end_131} :catch_140
    .catch Ljava/lang/Exception; {:try_start_123 .. :try_end_131} :catch_139
    .catchall {:try_start_123 .. :try_end_131} :catchall_132

    goto :goto_149

    .line 980
    .end local v0    # "i":I
    .end local v11    # "l":Lcom/mediatek/networkpolicymanager/INOSListener;
    .end local v14    # "n":I
    .end local v15    # "pfx":Ljava/lang/String;
    :catchall_132
    move-exception v0

    move-object/from16 v11, p1

    move-object/from16 v18, v10

    goto/16 :goto_377

    .line 972
    .restart local v14    # "n":I
    .restart local v15    # "pfx":Ljava/lang/String;
    :catch_139
    move-exception v0

    move-object/from16 v11, p1

    move-object/from16 v18, v10

    goto/16 :goto_337

    .line 970
    :catch_140
    move-exception v0

    move-object/from16 v11, p1

    move-object/from16 v18, v10

    goto/16 :goto_34e

    .line 953
    .restart local v0    # "i":I
    .restart local v11    # "l":Lcom/mediatek/networkpolicymanager/INOSListener;
    :cond_147
    :try_start_147
    const-string v12, "non-get"
    :try_end_149
    .catch Landroid/os/RemoteException; {:try_start_147 .. :try_end_149} :catch_1a5
    .catch Ljava/lang/Exception; {:try_start_147 .. :try_end_149} :catch_19e
    .catchall {:try_start_147 .. :try_end_149} :catchall_197

    :goto_149
    nop

    .line 954
    .local v12, "r":Ljava/lang/String;
    move-object/from16 v18, v10

    .end local v10    # "c":Ljava/lang/String;
    .restart local v18    # "c":Ljava/lang/String;
    :try_start_14c
    iget-object v10, v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager$2;->this$0:Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    invoke-static {v10, v9, v11}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$mneedReport(Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;Landroid/os/Bundle;Lcom/mediatek/networkpolicymanager/INOSListener;)Z

    move-result v10

    if-eqz v10, :cond_17d

    .line 955
    const-string v10, "JXNQRY"

    invoke-virtual {v12, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_16b

    const-string v10, "JXNSVR"

    .line 956
    invoke-virtual {v12, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_165

    goto :goto_16b

    .line 960
    :cond_165
    invoke-interface {v11, v3, v9}, Lcom/mediatek/networkpolicymanager/INOSListener;->onCfgParmChanged(ILandroid/os/Bundle;)V

    move-object/from16 v11, p1

    goto :goto_181

    .line 957
    :cond_16b
    :goto_16b
    iget-object v10, v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager$2;->this$0:Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    invoke-static {v10}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$fgetmContext(Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;)Landroid/content/Context;

    move-result-object v10

    invoke-static {v10}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->getInstance(Landroid/content/Context;)Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;

    move-result-object v10
    :try_end_175
    .catch Landroid/os/RemoteException; {:try_start_14c .. :try_end_175} :catch_192
    .catch Ljava/lang/Exception; {:try_start_14c .. :try_end_175} :catch_18d
    .catchall {:try_start_14c .. :try_end_175} :catchall_188

    .line 958
    move-object/from16 v19, v11

    move-object/from16 v11, p1

    .end local v11    # "l":Lcom/mediatek/networkpolicymanager/INOSListener;
    .local v19, "l":Lcom/mediatek/networkpolicymanager/INOSListener;
    :try_start_179
    invoke-virtual {v10, v11}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->notifyGeneralReport(Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;)V

    goto :goto_181

    .line 954
    .end local v19    # "l":Lcom/mediatek/networkpolicymanager/INOSListener;
    .restart local v11    # "l":Lcom/mediatek/networkpolicymanager/INOSListener;
    :cond_17d
    move-object/from16 v19, v11

    move-object/from16 v11, p1

    .line 946
    .end local v11    # "l":Lcom/mediatek/networkpolicymanager/INOSListener;
    .end local v12    # "r":Ljava/lang/String;
    :goto_181
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v12, v17

    move-object/from16 v10, v18

    goto :goto_10d

    .line 980
    .end local v0    # "i":I
    .end local v14    # "n":I
    .end local v15    # "pfx":Ljava/lang/String;
    :catchall_188
    move-exception v0

    move-object/from16 v11, p1

    goto/16 :goto_377

    .line 972
    .restart local v14    # "n":I
    .restart local v15    # "pfx":Ljava/lang/String;
    :catch_18d
    move-exception v0

    move-object/from16 v11, p1

    goto/16 :goto_337

    .line 970
    :catch_192
    move-exception v0

    move-object/from16 v11, p1

    goto/16 :goto_34e

    .line 980
    .end local v14    # "n":I
    .end local v15    # "pfx":Ljava/lang/String;
    .end local v18    # "c":Ljava/lang/String;
    .restart local v10    # "c":Ljava/lang/String;
    :catchall_197
    move-exception v0

    move-object/from16 v11, p1

    move-object/from16 v18, v10

    .end local v10    # "c":Ljava/lang/String;
    .restart local v18    # "c":Ljava/lang/String;
    goto/16 :goto_377

    .line 972
    .end local v18    # "c":Ljava/lang/String;
    .restart local v10    # "c":Ljava/lang/String;
    .restart local v14    # "n":I
    .restart local v15    # "pfx":Ljava/lang/String;
    :catch_19e
    move-exception v0

    move-object/from16 v11, p1

    move-object/from16 v18, v10

    .end local v10    # "c":Ljava/lang/String;
    .restart local v18    # "c":Ljava/lang/String;
    goto/16 :goto_337

    .line 970
    .end local v18    # "c":Ljava/lang/String;
    .restart local v10    # "c":Ljava/lang/String;
    :catch_1a5
    move-exception v0

    move-object/from16 v11, p1

    move-object/from16 v18, v10

    .end local v10    # "c":Ljava/lang/String;
    .restart local v18    # "c":Ljava/lang/String;
    goto/16 :goto_34e

    .line 946
    .end local v17    # "ifname":Ljava/lang/String;
    .end local v18    # "c":Ljava/lang/String;
    .restart local v0    # "i":I
    .restart local v10    # "c":Ljava/lang/String;
    .local v12, "ifname":Ljava/lang/String;
    :cond_1ac
    move-object/from16 v11, p1

    move-object/from16 v18, v10

    move-object/from16 v17, v12

    .line 964
    .end local v0    # "i":I
    .end local v10    # "c":Ljava/lang/String;
    .end local v12    # "ifname":Ljava/lang/String;
    .restart local v17    # "ifname":Ljava/lang/String;
    .restart local v18    # "c":Ljava/lang/String;
    goto/16 :goto_336

    .line 980
    .end local v14    # "n":I
    .end local v15    # "pfx":Ljava/lang/String;
    .end local v17    # "ifname":Ljava/lang/String;
    .end local v18    # "c":Ljava/lang/String;
    .restart local v10    # "c":Ljava/lang/String;
    .restart local v12    # "ifname":Ljava/lang/String;
    :catchall_1b4
    move-exception v0

    move-object/from16 v11, p1

    move-object/from16 v18, v10

    move-object/from16 v17, v12

    .end local v10    # "c":Ljava/lang/String;
    .end local v12    # "ifname":Ljava/lang/String;
    .restart local v17    # "ifname":Ljava/lang/String;
    .restart local v18    # "c":Ljava/lang/String;
    goto/16 :goto_377

    .line 972
    .end local v17    # "ifname":Ljava/lang/String;
    .end local v18    # "c":Ljava/lang/String;
    .restart local v10    # "c":Ljava/lang/String;
    .restart local v12    # "ifname":Ljava/lang/String;
    .restart local v14    # "n":I
    .restart local v15    # "pfx":Ljava/lang/String;
    :catch_1bd
    move-exception v0

    move-object/from16 v11, p1

    move-object/from16 v18, v10

    move-object/from16 v17, v12

    .end local v10    # "c":Ljava/lang/String;
    .end local v12    # "ifname":Ljava/lang/String;
    .restart local v17    # "ifname":Ljava/lang/String;
    .restart local v18    # "c":Ljava/lang/String;
    goto/16 :goto_337

    .line 970
    .end local v17    # "ifname":Ljava/lang/String;
    .end local v18    # "c":Ljava/lang/String;
    .restart local v10    # "c":Ljava/lang/String;
    .restart local v12    # "ifname":Ljava/lang/String;
    :catch_1c6
    move-exception v0

    move-object/from16 v11, p1

    move-object/from16 v18, v10

    move-object/from16 v17, v12

    .end local v10    # "c":Ljava/lang/String;
    .end local v12    # "ifname":Ljava/lang/String;
    .restart local v17    # "ifname":Ljava/lang/String;
    .restart local v18    # "c":Ljava/lang/String;
    goto/16 :goto_34e

    .line 972
    .end local v16    # "apid":Ljava/lang/String;
    .end local v17    # "ifname":Ljava/lang/String;
    .end local v18    # "c":Ljava/lang/String;
    .restart local v10    # "c":Ljava/lang/String;
    .local v11, "apid":Ljava/lang/String;
    .restart local v12    # "ifname":Ljava/lang/String;
    :catch_1cf
    move-exception v0

    move-object/from16 v18, v10

    move-object/from16 v16, v11

    move-object/from16 v17, v12

    move-object/from16 v11, p1

    .end local v10    # "c":Ljava/lang/String;
    .end local v11    # "apid":Ljava/lang/String;
    .end local v12    # "ifname":Ljava/lang/String;
    .restart local v16    # "apid":Ljava/lang/String;
    .restart local v17    # "ifname":Ljava/lang/String;
    .restart local v18    # "c":Ljava/lang/String;
    goto/16 :goto_337

    .line 970
    .end local v16    # "apid":Ljava/lang/String;
    .end local v17    # "ifname":Ljava/lang/String;
    .end local v18    # "c":Ljava/lang/String;
    .restart local v10    # "c":Ljava/lang/String;
    .restart local v11    # "apid":Ljava/lang/String;
    .restart local v12    # "ifname":Ljava/lang/String;
    :catch_1da
    move-exception v0

    move-object/from16 v18, v10

    move-object/from16 v16, v11

    move-object/from16 v17, v12

    move-object/from16 v11, p1

    .end local v10    # "c":Ljava/lang/String;
    .end local v11    # "apid":Ljava/lang/String;
    .end local v12    # "ifname":Ljava/lang/String;
    .restart local v16    # "apid":Ljava/lang/String;
    .restart local v17    # "ifname":Ljava/lang/String;
    .restart local v18    # "c":Ljava/lang/String;
    goto/16 :goto_34e

    .line 934
    .end local v16    # "apid":Ljava/lang/String;
    .end local v17    # "ifname":Ljava/lang/String;
    .end local v18    # "c":Ljava/lang/String;
    .restart local v10    # "c":Ljava/lang/String;
    .restart local v11    # "apid":Ljava/lang/String;
    .restart local v12    # "ifname":Ljava/lang/String;
    :pswitch_1e5
    move-object/from16 v18, v10

    move-object/from16 v16, v11

    move-object/from16 v17, v12

    move-object/from16 v11, p1

    .end local v10    # "c":Ljava/lang/String;
    .end local v11    # "apid":Ljava/lang/String;
    .end local v12    # "ifname":Ljava/lang/String;
    .restart local v16    # "apid":Ljava/lang/String;
    .restart local v17    # "ifname":Ljava/lang/String;
    .restart local v18    # "c":Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, ", SignalStrength:"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$smlogi(Ljava/lang/String;)V

    .line 935
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_208
    if-ge v0, v14, :cond_222

    .line 936
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsINOSListenerRemoteCallbackList()Landroid/os/RemoteCallbackList;

    move-result-object v10

    .line 937
    invoke-virtual {v10, v0}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v10

    check-cast v10, Lcom/mediatek/networkpolicymanager/INOSListener;

    .line 938
    .local v10, "l":Lcom/mediatek/networkpolicymanager/INOSListener;
    iget-object v12, v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager$2;->this$0:Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    invoke-static {v12, v9, v10}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$mneedReport(Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;Landroid/os/Bundle;Lcom/mediatek/networkpolicymanager/INOSListener;)Z

    move-result v12

    if-eqz v12, :cond_21f

    .line 939
    invoke-interface {v10, v3, v8, v9}, Lcom/mediatek/networkpolicymanager/INOSListener;->onMonitorSignalStrengthAlarm(IILandroid/os/Bundle;)V

    .line 935
    .end local v10    # "l":Lcom/mediatek/networkpolicymanager/INOSListener;
    :cond_21f
    add-int/lit8 v0, v0, 0x1

    goto :goto_208

    .line 942
    .end local v0    # "i":I
    :cond_222
    goto/16 :goto_336

    .line 924
    .end local v16    # "apid":Ljava/lang/String;
    .end local v17    # "ifname":Ljava/lang/String;
    .end local v18    # "c":Ljava/lang/String;
    .local v10, "c":Ljava/lang/String;
    .restart local v11    # "apid":Ljava/lang/String;
    .restart local v12    # "ifname":Ljava/lang/String;
    :pswitch_224
    move-object/from16 v18, v10

    move-object/from16 v16, v11

    move-object/from16 v17, v12

    move-object/from16 v11, p1

    .end local v10    # "c":Ljava/lang/String;
    .end local v11    # "apid":Ljava/lang/String;
    .end local v12    # "ifname":Ljava/lang/String;
    .restart local v16    # "apid":Ljava/lang/String;
    .restart local v17    # "ifname":Ljava/lang/String;
    .restart local v18    # "c":Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, ", FullLinkQuality:"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$smlogi(Ljava/lang/String;)V

    .line 925
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_247
    if-ge v0, v14, :cond_261

    .line 926
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsINOSListenerRemoteCallbackList()Landroid/os/RemoteCallbackList;

    move-result-object v10

    .line 927
    invoke-virtual {v10, v0}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v10

    check-cast v10, Lcom/mediatek/networkpolicymanager/INOSListener;

    .line 928
    .local v10, "l":Lcom/mediatek/networkpolicymanager/INOSListener;
    iget-object v12, v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager$2;->this$0:Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    invoke-static {v12, v9, v10}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$mneedReport(Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;Landroid/os/Bundle;Lcom/mediatek/networkpolicymanager/INOSListener;)Z

    move-result v12

    if-eqz v12, :cond_25e

    .line 929
    invoke-interface {v10, v3, v7, v9}, Lcom/mediatek/networkpolicymanager/INOSListener;->onMonitorFullLinkQualityAlarm(IILandroid/os/Bundle;)V

    .line 925
    .end local v10    # "l":Lcom/mediatek/networkpolicymanager/INOSListener;
    :cond_25e
    add-int/lit8 v0, v0, 0x1

    goto :goto_247

    .line 932
    .end local v0    # "i":I
    :cond_261
    goto/16 :goto_336

    .line 914
    .end local v16    # "apid":Ljava/lang/String;
    .end local v17    # "ifname":Ljava/lang/String;
    .end local v18    # "c":Ljava/lang/String;
    .local v10, "c":Ljava/lang/String;
    .restart local v11    # "apid":Ljava/lang/String;
    .restart local v12    # "ifname":Ljava/lang/String;
    :pswitch_263
    move-object/from16 v18, v10

    move-object/from16 v16, v11

    move-object/from16 v17, v12

    move-object/from16 v11, p1

    .end local v10    # "c":Ljava/lang/String;
    .end local v11    # "apid":Ljava/lang/String;
    .end local v12    # "ifname":Ljava/lang/String;
    .restart local v16    # "apid":Ljava/lang/String;
    .restart local v17    # "ifname":Ljava/lang/String;
    .restart local v18    # "c":Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, ", LocalLinkQuality:"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$smlogi(Ljava/lang/String;)V

    .line 915
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_286
    if-ge v0, v14, :cond_2a0

    .line 916
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsINOSListenerRemoteCallbackList()Landroid/os/RemoteCallbackList;

    move-result-object v10

    .line 917
    invoke-virtual {v10, v0}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v10

    check-cast v10, Lcom/mediatek/networkpolicymanager/INOSListener;

    .line 918
    .local v10, "l":Lcom/mediatek/networkpolicymanager/INOSListener;
    iget-object v12, v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager$2;->this$0:Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    invoke-static {v12, v9, v10}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$mneedReport(Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;Landroid/os/Bundle;Lcom/mediatek/networkpolicymanager/INOSListener;)Z

    move-result v12

    if-eqz v12, :cond_29d

    .line 919
    invoke-interface {v10, v3, v6, v9}, Lcom/mediatek/networkpolicymanager/INOSListener;->onMonitorLocalLinkQualityAlarm(IILandroid/os/Bundle;)V

    .line 915
    .end local v10    # "l":Lcom/mediatek/networkpolicymanager/INOSListener;
    :cond_29d
    add-int/lit8 v0, v0, 0x1

    goto :goto_286

    .line 922
    .end local v0    # "i":I
    :cond_2a0
    goto/16 :goto_336

    .line 904
    .end local v16    # "apid":Ljava/lang/String;
    .end local v17    # "ifname":Ljava/lang/String;
    .end local v18    # "c":Ljava/lang/String;
    .local v10, "c":Ljava/lang/String;
    .restart local v11    # "apid":Ljava/lang/String;
    .restart local v12    # "ifname":Ljava/lang/String;
    :pswitch_2a2
    move-object/from16 v18, v10

    move-object/from16 v16, v11

    move-object/from16 v17, v12

    move-object/from16 v11, p1

    .end local v10    # "c":Ljava/lang/String;
    .end local v11    # "apid":Ljava/lang/String;
    .end local v12    # "ifname":Ljava/lang/String;
    .restart local v16    # "apid":Ljava/lang/String;
    .restart local v17    # "ifname":Ljava/lang/String;
    .restart local v18    # "c":Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, ", MonitorSensitivity:"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$smlogi(Ljava/lang/String;)V

    .line 905
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_2c5
    if-ge v0, v14, :cond_2df

    .line 906
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsINOSListenerRemoteCallbackList()Landroid/os/RemoteCallbackList;

    move-result-object v10

    .line 907
    invoke-virtual {v10, v0}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v10

    check-cast v10, Lcom/mediatek/networkpolicymanager/INOSListener;

    .line 908
    .local v10, "l":Lcom/mediatek/networkpolicymanager/INOSListener;
    iget-object v12, v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager$2;->this$0:Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    invoke-static {v12, v9, v10}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$mneedReport(Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;Landroid/os/Bundle;Lcom/mediatek/networkpolicymanager/INOSListener;)Z

    move-result v12

    if-eqz v12, :cond_2dc

    .line 909
    invoke-interface {v10, v3, v5, v9}, Lcom/mediatek/networkpolicymanager/INOSListener;->onMonitorSensitivityChanged(IILandroid/os/Bundle;)V

    .line 905
    .end local v10    # "l":Lcom/mediatek/networkpolicymanager/INOSListener;
    :cond_2dc
    add-int/lit8 v0, v0, 0x1

    goto :goto_2c5

    .line 912
    .end local v0    # "i":I
    :cond_2df
    goto :goto_336

    .line 894
    .end local v16    # "apid":Ljava/lang/String;
    .end local v17    # "ifname":Ljava/lang/String;
    .end local v18    # "c":Ljava/lang/String;
    .local v10, "c":Ljava/lang/String;
    .restart local v11    # "apid":Ljava/lang/String;
    .restart local v12    # "ifname":Ljava/lang/String;
    :pswitch_2e0
    move-object/from16 v18, v10

    move-object/from16 v16, v11

    move-object/from16 v17, v12

    move-object/from16 v11, p1

    .end local v10    # "c":Ljava/lang/String;
    .end local v11    # "apid":Ljava/lang/String;
    .end local v12    # "ifname":Ljava/lang/String;
    .restart local v16    # "apid":Ljava/lang/String;
    .restart local v17    # "ifname":Ljava/lang/String;
    .restart local v18    # "c":Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, ", state:"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$smlogi(Ljava/lang/String;)V

    .line 895
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_303
    if-ge v0, v14, :cond_31d

    .line 896
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsINOSListenerRemoteCallbackList()Landroid/os/RemoteCallbackList;

    move-result-object v10

    .line 897
    invoke-virtual {v10, v0}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v10

    check-cast v10, Lcom/mediatek/networkpolicymanager/INOSListener;

    .line 898
    .local v10, "l":Lcom/mediatek/networkpolicymanager/INOSListener;
    iget-object v12, v1, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager$2;->this$0:Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;

    invoke-static {v12, v9, v10}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$mneedReport(Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;Landroid/os/Bundle;Lcom/mediatek/networkpolicymanager/INOSListener;)Z

    move-result v12

    if-eqz v12, :cond_31a

    .line 899
    invoke-interface {v10, v3, v4, v9}, Lcom/mediatek/networkpolicymanager/INOSListener;->onMonitorStateChanged(IILandroid/os/Bundle;)V

    .line 895
    .end local v10    # "l":Lcom/mediatek/networkpolicymanager/INOSListener;
    :cond_31a
    add-int/lit8 v0, v0, 0x1

    goto :goto_303

    .line 902
    .end local v0    # "i":I
    :cond_31d
    goto :goto_336

    .line 972
    :catch_31e
    move-exception v0

    goto :goto_337

    .line 970
    :catch_320
    move-exception v0

    goto :goto_34e

    .line 966
    :goto_322
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "[FastSwitch]: onFastSwitchInfoNotify, unsupported action:"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$smloge(Ljava/lang/String;)V
    :try_end_336
    .catch Landroid/os/RemoteException; {:try_start_179 .. :try_end_336} :catch_320
    .catch Ljava/lang/Exception; {:try_start_179 .. :try_end_336} :catch_31e
    .catchall {:try_start_179 .. :try_end_336} :catchall_379

    .line 978
    :goto_336
    goto :goto_365

    .line 977
    .local v0, "e":Ljava/lang/Exception;
    :goto_337
    :try_start_337
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "onFastSwitchInfoNotify fail, Exception: "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$smloge(Ljava/lang/String;)V

    goto :goto_365

    .line 971
    .local v0, "e":Landroid/os/RemoteException;
    :goto_34e
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "onFastSwitchInfoNotify fail: "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$smloge(Ljava/lang/String;)V

    .end local v0    # "e":Landroid/os/RemoteException;
    goto :goto_336

    .line 979
    :goto_365
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$sfgetsINOSListenerRemoteCallbackList()Landroid/os/RemoteCallbackList;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 980
    .end local v14    # "n":I
    .end local v15    # "pfx":Ljava/lang/String;
    monitor-exit v13

    .line 981
    return-void

    .line 980
    .end local v16    # "apid":Ljava/lang/String;
    .end local v17    # "ifname":Ljava/lang/String;
    .end local v18    # "c":Ljava/lang/String;
    .local v10, "c":Ljava/lang/String;
    .restart local v11    # "apid":Ljava/lang/String;
    .restart local v12    # "ifname":Ljava/lang/String;
    :catchall_36e
    move-exception v0

    move-object/from16 v18, v10

    move-object/from16 v16, v11

    move-object/from16 v17, v12

    move-object/from16 v11, p1

    .end local v10    # "c":Ljava/lang/String;
    .end local v11    # "apid":Ljava/lang/String;
    .end local v12    # "ifname":Ljava/lang/String;
    .restart local v16    # "apid":Ljava/lang/String;
    .restart local v17    # "ifname":Ljava/lang/String;
    .restart local v18    # "c":Ljava/lang/String;
    :goto_377
    monitor-exit v13
    :try_end_378
    .catchall {:try_start_337 .. :try_end_378} :catchall_379

    throw v0

    :catchall_379
    move-exception v0

    goto :goto_377

    .line 871
    .end local v16    # "apid":Ljava/lang/String;
    .end local v17    # "ifname":Ljava/lang/String;
    .end local v18    # "c":Ljava/lang/String;
    .restart local v10    # "c":Ljava/lang/String;
    .restart local v11    # "apid":Ljava/lang/String;
    .restart local v12    # "ifname":Ljava/lang/String;
    :cond_37b
    move-object/from16 v18, v10

    move-object/from16 v16, v11

    move-object/from16 v17, v12

    move-object/from16 v11, p1

    .line 873
    .end local v10    # "c":Ljava/lang/String;
    .end local v11    # "apid":Ljava/lang/String;
    .end local v12    # "ifname":Ljava/lang/String;
    .restart local v16    # "apid":Ljava/lang/String;
    .restart local v17    # "ifname":Ljava/lang/String;
    .restart local v18    # "c":Ljava/lang/String;
    :goto_383
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "[FastSwitch]: onFastSwitchInfoNotify, empty item, cap:"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v10, v18

    .end local v18    # "c":Ljava/lang/String;
    .restart local v10    # "c":Ljava/lang/String;
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v12, ", ifname:"

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v12, v17

    .end local v17    # "ifname":Ljava/lang/String;
    .restart local v12    # "ifname":Ljava/lang/String;
    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, ", apid:"

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v13, v16

    .end local v16    # "apid":Ljava/lang/String;
    .local v13, "apid":Ljava/lang/String;
    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$smloge(Ljava/lang/String;)V

    .line 875
    return-void

    :pswitch_data_3b4
    .packed-switch 0x65
        :pswitch_2e0
        :pswitch_2a2
        :pswitch_263
        :pswitch_224
        :pswitch_1e5
        :pswitch_ea
    .end packed-switch
.end method

.method public blacklist onNativeFastSwitchServiceDied()V
    .registers 2

    .line 846
    const-string v0, "[FastSwitch]: onNativeFastSwitchServiceDied"

    invoke-static {v0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$smloge(Ljava/lang/String;)V

    .line 847
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$smresetFastSwitch()V

    .line 848
    return-void
.end method
