.class public final Landroid/net/wifi/aware/AwareDataPathRequest$Builder;
.super Ljava/lang/Object;
.source "AwareDataPathRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/aware/AwareDataPathRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# static fields
.field private static final blacklist INVALID_CHANNEL:I = 0x0

.field private static final blacklist INVALID_PORT:I = 0x0

.field private static final blacklist INVALID_TRANSPORT_PROTOCOL:I = -0x1


# instance fields
.field private blacklist mPort:I

.field private blacklist mSecurityConfig:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

.field private blacklist mTransportProtocol:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 201
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/wifi/aware/AwareDataPathRequest$Builder;->mPort:I

    .line 202
    const/4 v0, -0x1

    iput v0, p0, Landroid/net/wifi/aware/AwareDataPathRequest$Builder;->mTransportProtocol:I

    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/net/wifi/aware/AwareDataPathRequest;
    .registers 5

    .line 285
    new-instance v0, Landroid/net/wifi/aware/AwareDataPathRequest;

    iget v1, p0, Landroid/net/wifi/aware/AwareDataPathRequest$Builder;->mPort:I

    iget v2, p0, Landroid/net/wifi/aware/AwareDataPathRequest$Builder;->mTransportProtocol:I

    iget-object v3, p0, Landroid/net/wifi/aware/AwareDataPathRequest$Builder;->mSecurityConfig:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    invoke-direct {v0, v1, v2, v3}, Landroid/net/wifi/aware/AwareDataPathRequest;-><init>(IILandroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;)V

    return-object v0
.end method

.method public blacklist setDataPathSecurityConfig(Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;)Landroid/net/wifi/aware/AwareDataPathRequest$Builder;
    .registers 4
    .param p1, "securityConfig"    # Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    .line 267
    if-eqz p1, :cond_13

    .line 272
    invoke-virtual {p1}, Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;->isValid()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 276
    iput-object p1, p0, Landroid/net/wifi/aware/AwareDataPathRequest$Builder;->mSecurityConfig:Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;

    .line 277
    return-object p0

    .line 273
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "The WifiAwareDataPathSecurityConfig is invalid"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 268
    :cond_13
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "The WifiAwareDataPathSecurityConfig should be non-null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setPort(I)Landroid/net/wifi/aware/AwareDataPathRequest$Builder;
    .registers 4
    .param p1, "port"    # I

    .line 221
    const/4 v0, 0x1

    if-lt p1, v0, :cond_b

    const v0, 0xffff

    if-gt p1, v0, :cond_b

    .line 225
    iput p1, p0, Landroid/net/wifi/aware/AwareDataPathRequest$Builder;->mPort:I

    .line 226
    return-object p0

    .line 222
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "The port must be a positive integer in range [1, 65535]"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setTransportProtocol(I)Landroid/net/wifi/aware/AwareDataPathRequest$Builder;
    .registers 4
    .param p1, "transportProtocol"    # I

    .line 249
    if-ltz p1, :cond_9

    const/16 v0, 0xff

    if-gt p1, v0, :cond_9

    .line 253
    iput p1, p0, Landroid/net/wifi/aware/AwareDataPathRequest$Builder;->mTransportProtocol:I

    .line 254
    return-object p0

    .line 250
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "The transport protocol must be in range [0, 255]"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
