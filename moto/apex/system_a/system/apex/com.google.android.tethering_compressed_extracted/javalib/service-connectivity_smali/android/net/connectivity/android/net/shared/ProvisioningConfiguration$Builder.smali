.class public Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;
.super Ljava/lang/Object;
.source "ProvisioningConfiguration.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field protected mConfig:Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    new-instance v0, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;

    return-void
.end method


# virtual methods
.method public build()Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;
    .registers 3

    .line 317
    iget-object p0, p0, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;

    iget v0, p0, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;->mIPv6ProvisioningMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_13

    iget v0, p0, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;->mIPv4ProvisioningMode:I

    if-nez v0, :cond_c

    goto :goto_13

    .line 319
    :cond_c
    const-string p0, "IPv4 must be disabled in IPv6 link-localonly mode."

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 322
    :cond_13
    :goto_13
    new-instance v0, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;

    invoke-direct {v0, p0}, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;-><init>(Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;)V

    return-object v0
.end method

.method public withIpv6LinkLocalOnly()Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;
    .registers 3

    .line 277
    iget-object v0, p0, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;

    const/4 v1, 0x2

    iput v1, v0, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;->mIPv6ProvisioningMode:I

    return-object p0
.end method

.method public withProvisioningTimeoutMs(I)Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;
    .registers 3

    .line 195
    iget-object v0, p0, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;

    iput p1, v0, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;->mProvisioningTimeoutMs:I

    return-object p0
.end method

.method public withRandomMacAddress()Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;
    .registers 3

    .line 203
    iget-object v0, p0, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;

    const/4 v1, 0x0

    iput v1, v0, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;->mIPv6AddrGenMode:I

    return-object p0
.end method

.method public withStaticConfiguration(Landroid/net/StaticIpConfiguration;)Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;
    .registers 4

    .line 178
    iget-object v0, p0, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;

    const/4 v1, 0x1

    iput v1, v0, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;->mIPv4ProvisioningMode:I

    .line 179
    iput-object p1, v0, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;->mStaticIpConfig:Landroid/net/StaticIpConfiguration;

    return-object p0
.end method

.method public withoutIPv4()Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;
    .registers 3

    .line 108
    iget-object v0, p0, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration$Builder;->mConfig:Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;

    const/4 v1, 0x0

    iput v1, v0, Landroid/net/connectivity/android/net/shared/ProvisioningConfiguration;->mIPv4ProvisioningMode:I

    return-object p0
.end method
