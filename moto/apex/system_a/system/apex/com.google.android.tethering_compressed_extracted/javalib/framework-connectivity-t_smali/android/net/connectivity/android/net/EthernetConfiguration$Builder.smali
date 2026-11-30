.class public final Landroid/net/connectivity/android/net/EthernetConfiguration$Builder;
.super Ljava/lang/Object;
.source "EthernetConfiguration.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/android/net/EthernetConfiguration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mIpConfiguration:Landroid/net/IpConfiguration;

.field private blacklist mMeteredOverride:I

.field private blacklist mNetworkCapabilities:Landroid/net/NetworkCapabilities;

.field private blacklist mPersistence:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 256
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 259
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/connectivity/android/net/EthernetConfiguration$Builder;->mMeteredOverride:I

    .line 260
    iput v0, p0, Landroid/net/connectivity/android/net/EthernetConfiguration$Builder;->mPersistence:I

    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/net/connectivity/android/net/EthernetConfiguration;
    .registers 9

    .line 315
    iget-object v0, p0, Landroid/net/connectivity/android/net/EthernetConfiguration$Builder;->mIpConfiguration:Landroid/net/IpConfiguration;

    if-nez v0, :cond_11

    iget-object v0, p0, Landroid/net/connectivity/android/net/EthernetConfiguration$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    if-eqz v0, :cond_9

    goto :goto_11

    .line 316
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "IP configuration and network capabilities areboth null, cannot construct an empty EthernetConfiguration."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 320
    :cond_11
    :goto_11
    iget v0, p0, Landroid/net/connectivity/android/net/EthernetConfiguration$Builder;->mPersistence:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_23

    iget-object v0, p0, Landroid/net/connectivity/android/net/EthernetConfiguration$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    if-nez v0, :cond_1b

    goto :goto_23

    .line 321
    :cond_1b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Network capabilities cannot be persisted."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 323
    :cond_23
    :goto_23
    new-instance v2, Landroid/net/connectivity/android/net/EthernetConfiguration;

    iget-object v3, p0, Landroid/net/connectivity/android/net/EthernetConfiguration$Builder;->mIpConfiguration:Landroid/net/IpConfiguration;

    iget-object v4, p0, Landroid/net/connectivity/android/net/EthernetConfiguration$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    iget v5, p0, Landroid/net/connectivity/android/net/EthernetConfiguration$Builder;->mMeteredOverride:I

    iget v6, p0, Landroid/net/connectivity/android/net/EthernetConfiguration$Builder;->mPersistence:I

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v7}, Landroid/net/connectivity/android/net/EthernetConfiguration;-><init>(Landroid/net/IpConfiguration;Landroid/net/NetworkCapabilities;IILandroid/net/connectivity/android/net/EthernetConfiguration-IA;)V

    return-object v2
.end method

.method public blacklist setIpConfiguration(Landroid/net/IpConfiguration;)Landroid/net/connectivity/android/net/EthernetConfiguration$Builder;
    .registers 2
    .param p1, "ipConfiguration"    # Landroid/net/IpConfiguration;

    .line 301
    iput-object p1, p0, Landroid/net/connectivity/android/net/EthernetConfiguration$Builder;->mIpConfiguration:Landroid/net/IpConfiguration;

    .line 302
    return-object p0
.end method

.method public blacklist setMeteredOverride(I)Landroid/net/connectivity/android/net/EthernetConfiguration$Builder;
    .registers 5
    .param p1, "meteredOverride"    # I

    .line 270
    packed-switch p1, :pswitch_data_20

    .line 277
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid metered override value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 274
    :pswitch_1c
    iput p1, p0, Landroid/net/connectivity/android/net/EthernetConfiguration$Builder;->mMeteredOverride:I

    .line 275
    return-object p0

    nop

    :pswitch_data_20
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1c
        :pswitch_1c
    .end packed-switch
.end method

.method public blacklist setNetworkCapabilities(Landroid/net/NetworkCapabilities;)Landroid/net/connectivity/android/net/EthernetConfiguration$Builder;
    .registers 2
    .param p1, "capabilities"    # Landroid/net/NetworkCapabilities;

    .line 308
    iput-object p1, p0, Landroid/net/connectivity/android/net/EthernetConfiguration$Builder;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    .line 309
    return-object p0
.end method

.method public blacklist setPersistence(I)Landroid/net/connectivity/android/net/EthernetConfiguration$Builder;
    .registers 5
    .param p1, "persistence"    # I

    .line 288
    packed-switch p1, :pswitch_data_20

    .line 294
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid persistence value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 291
    :pswitch_1c
    iput p1, p0, Landroid/net/connectivity/android/net/EthernetConfiguration$Builder;->mPersistence:I

    .line 292
    return-object p0

    nop

    :pswitch_data_20
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1c
    .end packed-switch
.end method
