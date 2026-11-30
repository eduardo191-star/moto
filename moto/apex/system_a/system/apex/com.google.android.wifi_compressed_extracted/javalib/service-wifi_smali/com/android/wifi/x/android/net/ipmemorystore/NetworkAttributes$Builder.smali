.class public Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes$Builder;
.super Ljava/lang/Object;
.source "NetworkAttributes.java"


# instance fields
.field private mAssignedAddress:Ljava/net/Inet4Address;

.field private mAssignedAddressExpiry:Ljava/lang/Long;

.field private mCluster:Ljava/lang/String;

.field private mDnsAddresses:Ljava/util/List;

.field private mIpv6ProvLossQuirk:Lcom/android/wifi/x/android/net/networkstack/aidl/quirks/IPv6ProvisioningLossQuirk;

.field private mMtu:Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 243
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes;
    .registers 8

    .line 336
    new-instance v0, Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes;

    iget-object v1, p0, Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes$Builder;->mAssignedAddress:Ljava/net/Inet4Address;

    iget-object v2, p0, Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes$Builder;->mAssignedAddressExpiry:Ljava/lang/Long;

    iget-object v3, p0, Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes$Builder;->mCluster:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes$Builder;->mDnsAddresses:Ljava/util/List;

    iget-object v5, p0, Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes$Builder;->mMtu:Ljava/lang/Integer;

    iget-object v6, p0, Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes$Builder;->mIpv6ProvLossQuirk:Lcom/android/wifi/x/android/net/networkstack/aidl/quirks/IPv6ProvisioningLossQuirk;

    invoke-direct/range {v0 .. v6}, Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes;-><init>(Ljava/net/Inet4Address;Ljava/lang/Long;Ljava/lang/String;Ljava/util/List;Ljava/lang/Integer;Lcom/android/wifi/x/android/net/networkstack/aidl/quirks/IPv6ProvisioningLossQuirk;)V

    return-object v0
.end method

.method public setCluster(Ljava/lang/String;)Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes$Builder;
    .registers 2

    .line 289
    iput-object p1, p0, Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes$Builder;->mCluster:Ljava/lang/String;

    return-object p0
.end method
