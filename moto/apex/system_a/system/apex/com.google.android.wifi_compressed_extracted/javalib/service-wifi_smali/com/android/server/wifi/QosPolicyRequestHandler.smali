.class public Lcom/android/server/wifi/QosPolicyRequestHandler;
.super Ljava/lang/Object;
.source "QosPolicyRequestHandler.java"


# static fields
.field public static final PROCESSING_TIMEOUT_MILLIS:I = 0x1f4


# instance fields
.field private final mClientModeImpl:Lcom/android/server/wifi/ClientModeImpl;

.field private mHandler:Landroid/os/Handler;

.field private final mInterfaceName:Ljava/lang/String;

.field private mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

.field private mNumQosPoliciesInRequest:I

.field private mQosPolicyRequestQueue:Ljava/util/List;

.field private mQosPolicyStatusList:Ljava/util/List;

.field private mQosRequestDialogToken:I

.field private mQosRequestIsProcessing:Z

.field private mQosResourcesAvailable:Z

.field private mVerboseLoggingEnabled:Z

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;


# direct methods
.method public static synthetic $r8$lambda$5cl1e4sI1Weq4WR8bzljHjt1ihE(Lcom/android/server/wifi/QosPolicyRequestHandler;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/QosPolicyRequestHandler;->lambda$sendQosPolicyResponseIfReady$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$9cnukz2Vh4zTrptIxfkQZ0raJ_Q(Lcom/android/server/wifi/QosPolicyRequestHandler;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/QosPolicyRequestHandler;->lambda$processQosPolicyRequest$1(I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/ClientModeImpl;Landroid/os/HandlerThread;)V
    .registers 6

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 58
    iput-boolean v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosRequestIsProcessing:Z

    .line 59
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosPolicyStatusList:Ljava/util/List;

    .line 60
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosPolicyRequestQueue:Ljava/util/List;

    .line 65
    iput-object p1, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mInterfaceName:Ljava/lang/String;

    .line 66
    iput-object p2, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 67
    iput-object p3, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mClientModeImpl:Lcom/android/server/wifi/ClientModeImpl;

    .line 68
    new-instance p1, Landroid/os/Handler;

    invoke-virtual {p4}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method private checkForProcessingStall(I)V
    .registers 4

    .line 174
    iget-boolean v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosRequestIsProcessing:Z

    if-eqz v0, :cond_1e

    iget v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosRequestDialogToken:I

    if-ne p1, v0, :cond_1e

    .line 175
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Stop processing stalled QoS request "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "QosPolicyRequestHandler"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    invoke-direct {p0}, Lcom/android/server/wifi/QosPolicyRequestHandler;->resetProcessingState()V

    :cond_1e
    return-void
.end method

.method private synthetic lambda$processQosPolicyRequest$1(I)V
    .registers 2

    .line 272
    invoke-direct {p0, p1}, Lcom/android/server/wifi/QosPolicyRequestHandler;->checkForProcessingStall(I)V

    return-void
.end method

.method private synthetic lambda$sendQosPolicyResponseIfReady$0()V
    .registers 1

    .line 160
    invoke-direct {p0}, Lcom/android/server/wifi/QosPolicyRequestHandler;->processNextQosPolicyRequestIfPossible()V

    return-void
.end method

.method private processNextQosPolicyRequestIfPossible()V
    .registers 4

    .line 165
    iget-boolean v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosRequestIsProcessing:Z

    if-nez v0, :cond_2c

    iget-object v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosPolicyRequestQueue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_2c

    .line 166
    iget-object v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosPolicyRequestQueue:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    .line 167
    iget-object v2, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosPolicyRequestQueue:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    const/4 v1, 0x1

    .line 168
    iput-boolean v1, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosRequestIsProcessing:Z

    .line 169
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-direct {p0, v1, v0}, Lcom/android/server/wifi/QosPolicyRequestHandler;->processQosPolicyRequest(ILjava/util/List;)V

    :cond_2c
    return-void
.end method

.method private processQosPolicyRequest(ILjava/util/List;)V
    .registers 16

    .line 191
    iget-object v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    const-string v1, "QosPolicyRequestHandler"

    if-nez v0, :cond_c

    .line 192
    const-string p0, "Attempted to call processQosPolicyRequest, but mNetworkAgent is null"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 196
    :cond_c
    iput p1, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosRequestDialogToken:I

    const/4 v2, 0x1

    .line 197
    iput-boolean v2, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosResourcesAvailable:Z

    .line 198
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mNumQosPoliciesInRequest:I

    .line 199
    iget-object v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosPolicyStatusList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 201
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_26

    .line 202
    invoke-direct {p0}, Lcom/android/server/wifi/QosPolicyRequestHandler;->sendQosPolicyResponseIfReady()V

    return-void

    .line 207
    :cond_26
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 208
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_45

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;

    .line 209
    iget-byte v4, v4, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->policyId:B

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_2f

    .line 211
    :cond_45
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-eq v3, v0, :cond_65

    .line 212
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_53
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_127

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;

    .line 213
    iget-byte p2, p2, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->policyId:B

    invoke-direct {p0, p2}, Lcom/android/server/wifi/QosPolicyRequestHandler;->rejectQosPolicy(I)V

    goto :goto_53

    .line 218
    :cond_65
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_127

    .line 223
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x0

    move v4, v0

    move v5, v4

    move v6, v5

    move v7, v6

    move v8, v7

    move v9, v8

    :goto_76
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_114

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;

    .line 224
    invoke-virtual {v3}, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->isRemoveRequest()Z

    move-result v0

    if-eqz v0, :cond_91

    .line 225
    iget-object v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    iget-byte v3, v3, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->policyId:B

    invoke-virtual {v0, v3}, Landroid/net/NetworkAgent;->sendRemoveDscpPolicy(I)V

    goto :goto_76

    .line 226
    :cond_91
    invoke-virtual {v3}, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->isAddRequest()Z

    move-result v0

    if-eqz v0, :cond_108

    add-int/lit8 v4, v4, 0x1

    .line 228
    iget-object v0, v3, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->classifierParams:Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyClassifierParams;

    iget-boolean v0, v0, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyClassifierParams;->isValid:Z

    if-nez v0, :cond_a5

    .line 229
    iget-byte v0, v3, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->policyId:B

    invoke-direct {p0, v0}, Lcom/android/server/wifi/QosPolicyRequestHandler;->rejectQosPolicy(I)V

    goto :goto_76

    .line 232
    :cond_a5
    new-instance v0, Landroid/net/DscpPolicy$Builder;

    iget-byte v10, v3, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->policyId:B

    iget-byte v11, v3, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->dscp:B

    invoke-direct {v0, v10, v11}, Landroid/net/DscpPolicy$Builder;-><init>(II)V

    iget-object v10, v3, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->classifierParams:Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyClassifierParams;

    iget v10, v10, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyClassifierParams;->srcPort:I

    .line 234
    invoke-virtual {v0, v10}, Landroid/net/DscpPolicy$Builder;->setSourcePort(I)Landroid/net/DscpPolicy$Builder;

    move-result-object v0

    iget-object v10, v3, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->classifierParams:Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyClassifierParams;

    iget v10, v10, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyClassifierParams;->protocol:I

    .line 235
    invoke-virtual {v0, v10}, Landroid/net/DscpPolicy$Builder;->setProtocol(I)Landroid/net/DscpPolicy$Builder;

    move-result-object v0

    iget-object v10, v3, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->classifierParams:Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyClassifierParams;

    iget-object v10, v10, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyClassifierParams;->dstPortRange:Landroid/util/Range;

    .line 236
    invoke-virtual {v0, v10}, Landroid/net/DscpPolicy$Builder;->setDestinationPortRange(Landroid/util/Range;)Landroid/net/DscpPolicy$Builder;

    move-result-object v0

    .line 239
    iget-object v10, v3, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->classifierParams:Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyClassifierParams;

    iget-boolean v11, v10, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyClassifierParams;->hasSrcIp:Z

    if-eqz v11, :cond_d2

    .line 240
    iget-object v5, v10, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyClassifierParams;->srcIp:Ljava/net/InetAddress;

    invoke-virtual {v0, v5}, Landroid/net/DscpPolicy$Builder;->setSourceAddress(Ljava/net/InetAddress;)Landroid/net/DscpPolicy$Builder;

    move v5, v2

    .line 243
    :cond_d2
    iget-object v10, v3, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->classifierParams:Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyClassifierParams;

    iget-boolean v11, v10, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyClassifierParams;->hasDstIp:Z

    if-eqz v11, :cond_de

    .line 244
    iget-object v6, v10, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyClassifierParams;->dstIp:Ljava/net/InetAddress;

    invoke-virtual {v0, v6}, Landroid/net/DscpPolicy$Builder;->setDestinationAddress(Ljava/net/InetAddress;)Landroid/net/DscpPolicy$Builder;

    move v6, v2

    .line 249
    :cond_de
    iget-object v10, v3, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->classifierParams:Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyClassifierParams;

    iget v11, v10, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyClassifierParams;->srcPort:I

    const/4 v12, -0x1

    if-eq v11, v12, :cond_e6

    move v8, v2

    .line 252
    :cond_e6
    iget v11, v10, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyClassifierParams;->protocol:I

    if-eq v11, v12, :cond_eb

    move v9, v2

    .line 255
    :cond_eb
    iget-object v10, v10, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyClassifierParams;->dstPortRange:Landroid/util/Range;

    if-eqz v10, :cond_f0

    move v7, v2

    .line 260
    :cond_f0
    :try_start_f0
    iget-object v10, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    invoke-virtual {v0}, Landroid/net/DscpPolicy$Builder;->build()Landroid/net/DscpPolicy;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/net/NetworkAgent;->sendAddDscpPolicy(Landroid/net/DscpPolicy;)V
    :try_end_f9
    .catch Ljava/lang/IllegalArgumentException; {:try_start_f0 .. :try_end_f9} :catch_fb

    goto/16 :goto_76

    :catch_fb
    move-exception v0

    .line 262
    const-string v10, "Unable to send DSCP policy "

    invoke-static {v1, v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 263
    iget-byte v0, v3, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->policyId:B

    invoke-direct {p0, v0}, Lcom/android/server/wifi/QosPolicyRequestHandler;->rejectQosPolicy(I)V

    goto/16 :goto_76

    .line 267
    :cond_108
    const-string v0, "Unknown request type received"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 268
    iget-byte v0, v3, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;->policyId:B

    invoke-direct {p0, v0}, Lcom/android/server/wifi/QosPolicyRequestHandler;->rejectQosPolicy(I)V

    goto/16 :goto_76

    .line 272
    :cond_114
    iget-object p2, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/android/server/wifi/QosPolicyRequestHandler$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/QosPolicyRequestHandler$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/QosPolicyRequestHandler;I)V

    const-wide/16 p0, 0x1f4

    invoke-virtual {p2, v0, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    if-eqz v4, :cond_127

    const/16 v3, 0x47c

    .line 275
    invoke-static/range {v3 .. v9}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(IIZZZZZ)V

    :cond_127
    return-void
.end method

.method private rejectQosPolicy(I)V
    .registers 5

    .line 150
    iget-object v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosPolicyStatusList:Ljava/util/List;

    new-instance v1, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;

    const/4 v2, 0x1

    invoke-direct {v1, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;-><init>(II)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 152
    invoke-direct {p0}, Lcom/android/server/wifi/QosPolicyRequestHandler;->sendQosPolicyResponseIfReady()V

    return-void
.end method

.method private resetProcessingState()V
    .registers 3

    const/4 v0, 0x0

    .line 181
    iput-boolean v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosRequestIsProcessing:Z

    .line 182
    iget-object v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosPolicyRequestQueue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 183
    iget-object v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mClientModeImpl:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/ClientModeImpl;->clearQueuedQosMessages()V

    .line 184
    iget-object v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v1, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->removeAllQosPolicies(Ljava/lang/String;)Z

    .line 185
    iget-object p0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    if-eqz p0, :cond_1b

    .line 186
    invoke-virtual {p0}, Landroid/net/NetworkAgent;->sendRemoveAllDscpPolicies()V

    :cond_1b
    return-void
.end method

.method private sendQosPolicyResponseIfReady()V
    .registers 6

    .line 156
    iget-boolean v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosRequestIsProcessing:Z

    if-eqz v0, :cond_28

    iget-object v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosPolicyStatusList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mNumQosPoliciesInRequest:I

    if-ne v0, v1, :cond_28

    .line 157
    iget-object v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v1, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mInterfaceName:Ljava/lang/String;

    iget v2, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosRequestDialogToken:I

    iget-boolean v3, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosResourcesAvailable:Z

    iget-object v4, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosPolicyStatusList:Ljava/util/List;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/android/server/wifi/WifiNative;->sendQosPolicyResponse(Ljava/lang/String;IZLjava/util/List;)Z

    const/4 v0, 0x0

    .line 159
    iput-boolean v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosRequestIsProcessing:Z

    .line 160
    iget-object v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/QosPolicyRequestHandler$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/QosPolicyRequestHandler$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/QosPolicyRequestHandler;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_28
    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 83
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mQosRequestDialogToken: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosRequestDialogToken:I

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 84
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mNumQosPoliciesInRequest: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mNumQosPoliciesInRequest:I

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 85
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mQosResourcesAvailable: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosResourcesAvailable:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 86
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mQosPolicyStatusList size: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosPolicyStatusList:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 87
    iget-object p1, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosPolicyStatusList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_56
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_80

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;

    .line 88
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "    Policy id: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p3, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;->policyId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", status: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p3, p3, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;->statusCode:I

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_56

    .line 91
    :cond_80
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mQosPolicyRequestQueue size: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosPolicyRequestQueue:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 92
    iget-object p0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosPolicyRequestQueue:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_9d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_f2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/Pair;

    .line 93
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "    Dialog token: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", Num policies: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    .line 94
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 93
    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 95
    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_9d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;

    .line 96
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "        "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_d4

    :cond_f2
    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 75
    iput-boolean p1, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public queueQosPolicyRequest(ILjava/util/List;)V
    .registers 5

    .line 123
    iget-object v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    if-nez v0, :cond_c

    .line 124
    const-string p0, "QosPolicyRequestHandler"

    const-string p1, "Attempted to call queueQosPolicyRequest, but mNetworkAgent is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 127
    :cond_c
    iget-object v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosPolicyRequestQueue:Ljava/util/List;

    new-instance v1, Landroid/util/Pair;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {v1, p1, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 128
    invoke-direct {p0}, Lcom/android/server/wifi/QosPolicyRequestHandler;->processNextQosPolicyRequestIfPossible()V

    return-void
.end method

.method public setNetworkAgent(Lcom/android/server/wifi/WifiNetworkAgent;)V
    .registers 3

    .line 105
    iget-object v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    .line 106
    iput-object p1, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    if-nez p1, :cond_14

    .line 108
    iget-object p1, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosPolicyStatusList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 109
    iget-object p1, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosPolicyRequestQueue:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    const/4 p1, 0x0

    .line 110
    iput-boolean p1, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosRequestIsProcessing:Z

    return-void

    :cond_14
    if-eqz v0, :cond_19

    .line 113
    invoke-direct {p0}, Lcom/android/server/wifi/QosPolicyRequestHandler;->resetProcessingState()V

    :cond_19
    return-void
.end method

.method public setQosPolicyStatus(II)V
    .registers 5

    .line 137
    iget-object v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    if-nez v0, :cond_c

    .line 138
    const-string p0, "QosPolicyRequestHandler"

    const-string p1, "Attempted to call setQosPolicyStatus, but mNetworkAgent is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 142
    :cond_c
    iget-object v0, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosPolicyStatusList:Ljava/util/List;

    new-instance v1, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;

    invoke-direct {v1, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;-><init>(II)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x3

    if-ne p2, p1, :cond_1c

    const/4 p1, 0x0

    .line 144
    iput-boolean p1, p0, Lcom/android/server/wifi/QosPolicyRequestHandler;->mQosResourcesAvailable:Z

    .line 146
    :cond_1c
    invoke-direct {p0}, Lcom/android/server/wifi/QosPolicyRequestHandler;->sendQosPolicyResponseIfReady()V

    return-void
.end method
