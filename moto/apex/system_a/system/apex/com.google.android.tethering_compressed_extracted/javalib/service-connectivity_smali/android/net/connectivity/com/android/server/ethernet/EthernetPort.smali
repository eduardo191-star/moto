.class public Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;
.super Ljava/lang/Object;
.source "EthernetPort.java"


# instance fields
.field private final mInterfaceIndex:I

.field private final mInterfaceName:Ljava/lang/String;

.field private final mMacAddress:Landroid/net/MacAddress;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/net/MacAddress;I)V
    .registers 5

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_14

    if-eqz p2, :cond_14

    if-lez p3, :cond_14

    .line 45
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->mInterfaceName:Ljava/lang/String;

    .line 46
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->mMacAddress:Landroid/net/MacAddress;

    .line 47
    iput p3, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->mInterfaceIndex:I

    return-void

    .line 41
    :cond_14
    const-string p0, "Ethernet port should have valid interface name, MAC address and interface index."

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 93
    :cond_4
    instance-of v1, p1, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 97
    :cond_a
    check-cast p1, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;

    .line 98
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->mInterfaceName:Ljava/lang/String;

    iget-object v3, p1, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->mInterfaceName:Ljava/lang/String;

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_27

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->mMacAddress:Landroid/net/MacAddress;

    iget-object v3, p1, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->mMacAddress:Landroid/net/MacAddress;

    .line 99
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_27

    iget p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->mInterfaceIndex:I

    iget p1, p1, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->mInterfaceIndex:I

    if-ne p0, p1, :cond_27

    return v0

    :cond_27
    return v2
.end method

.method public getInterfaceName()Ljava/lang/String;
    .registers 1

    .line 54
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->mInterfaceName:Ljava/lang/String;

    return-object p0
.end method

.method public getMacAddress()Landroid/net/MacAddress;
    .registers 1

    .line 61
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->mMacAddress:Landroid/net/MacAddress;

    return-object p0
.end method

.method public hashCode()I
    .registers 3

    .line 84
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->mMacAddress:Landroid/net/MacAddress;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->mInterfaceName:Ljava/lang/String;

    iget p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->mInterfaceIndex:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public matches(Ljava/lang/String;)Z
    .registers 2

    .line 73
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "EthernetPort("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", ifindex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->mInterfaceIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", MAC="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetPort;->mMacAddress:Landroid/net/MacAddress;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
