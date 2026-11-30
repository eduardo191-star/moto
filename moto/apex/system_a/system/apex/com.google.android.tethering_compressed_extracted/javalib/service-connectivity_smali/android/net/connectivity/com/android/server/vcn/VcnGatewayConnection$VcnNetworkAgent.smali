.class public Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;
.super Ljava/lang/Object;
.source "VcnGatewayConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "VcnNetworkAgent"
.end annotation


# instance fields
.field private final mId:I

.field private final mImpl:Landroid/net/NetworkAgent;

.field private mValidationStatus:I


# direct methods
.method public constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Ljava/lang/String;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/NetworkScore;Landroid/net/NetworkAgentConfig;Landroid/net/NetworkProvider;Ljava/util/function/Consumer;Ljava/util/function/Consumer;)V
    .registers 22

    .line 3094
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 3083
    iput v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->mValidationStatus:I

    .line 3095
    new-instance v0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent$1;

    .line 3097
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 3098
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnContext;->getLooper()Landroid/os/Looper;

    move-result-object v3

    move-object v1, p0

    move-object v4, p2

    move-object v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move-object/from16 v11, p9

    invoke-direct/range {v0 .. v11}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent$1;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;Landroid/content/Context;Landroid/os/Looper;Ljava/lang/String;Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;Landroid/net/NetworkScore;Landroid/net/NetworkAgentConfig;Landroid/net/NetworkProvider;Ljava/util/function/Consumer;Ljava/util/function/Consumer;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->mImpl:Landroid/net/NetworkAgent;

    .line 3115
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->mId:I

    return-void
.end method


# virtual methods
.method public getIdentityHashCode()I
    .registers 1

    .line 3150
    iget p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->mId:I

    return p0
.end method

.method public getNetwork()Landroid/net/Network;
    .registers 1

    .line 3156
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->mImpl:Landroid/net/NetworkAgent;

    invoke-virtual {p0}, Landroid/net/NetworkAgent;->getNetwork()Landroid/net/Network;

    move-result-object p0

    return-object p0
.end method

.method public logAndUpdateValidationStatus(Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;II)V
    .registers 6

    .line 3167
    iget v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->mId:I

    iget v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->mValidationStatus:I

    invoke-virtual {p1, p2, v0, v1, p3}, Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;->logVcnNetworkValidationStatus(IIII)V

    .line 3169
    iput p3, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->mValidationStatus:I

    return-void
.end method

.method public markConnected()V
    .registers 1

    .line 3125
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->mImpl:Landroid/net/NetworkAgent;

    invoke-virtual {p0}, Landroid/net/NetworkAgent;->markConnected()V

    return-void
.end method

.method public register()V
    .registers 1

    .line 3120
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->mImpl:Landroid/net/NetworkAgent;

    invoke-virtual {p0}, Landroid/net/NetworkAgent;->register()Landroid/net/Network;

    return-void
.end method

.method public sendLinkProperties(Landroid/net/LinkProperties;)V
    .registers 2

    .line 3140
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->mImpl:Landroid/net/NetworkAgent;

    invoke-virtual {p0, p1}, Landroid/net/NetworkAgent;->sendLinkProperties(Landroid/net/LinkProperties;)V

    return-void
.end method

.method public sendNetworkCapabilities(Landroid/net/NetworkCapabilities;)V
    .registers 2

    .line 3135
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->mImpl:Landroid/net/NetworkAgent;

    invoke-virtual {p0, p1}, Landroid/net/NetworkAgent;->sendNetworkCapabilities(Landroid/net/NetworkCapabilities;)V

    return-void
.end method

.method public setUnderlyingNetworks(Ljava/util/List;)V
    .registers 2

    .line 3145
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->mImpl:Landroid/net/NetworkAgent;

    invoke-virtual {p0, p1}, Landroid/net/NetworkAgent;->setUnderlyingNetworks(Ljava/util/List;)V

    return-void
.end method

.method public unregister()V
    .registers 1

    .line 3130
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->mImpl:Landroid/net/NetworkAgent;

    invoke-virtual {p0}, Landroid/net/NetworkAgent;->unregister()V

    return-void
.end method
