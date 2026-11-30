.class public Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;
.super Ljava/lang/Object;
.source "ExternalApproverManager.java"


# instance fields
.field mDeviceAddress:Landroid/net/MacAddress;

.field mIBinder:Landroid/os/IBinder;

.field mMessage:Landroid/os/Message;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/p2p/ExternalApproverManager;Landroid/os/IBinder;Landroid/net/MacAddress;Landroid/os/Message;)V
    .registers 5

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 154
    iput-object p2, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->mIBinder:Landroid/os/IBinder;

    .line 155
    iput-object p3, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->mDeviceAddress:Landroid/net/MacAddress;

    .line 156
    iput-object p4, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->mMessage:Landroid/os/Message;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_33

    .line 174
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_33

    .line 176
    :cond_12
    check-cast p1, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;

    .line 177
    iget-object v2, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->mIBinder:Landroid/os/IBinder;

    iget-object v3, p1, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->mIBinder:Landroid/os/IBinder;

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_33

    iget-object v2, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->mDeviceAddress:Landroid/net/MacAddress;

    iget-object v3, p1, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->mDeviceAddress:Landroid/net/MacAddress;

    .line 178
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_33

    iget-object p0, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->mMessage:Landroid/os/Message;

    iget-object p1, p1, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->mMessage:Landroid/os/Message;

    .line 179
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_33

    return v0

    :cond_33
    :goto_33
    return v1
.end method

.method public getAddress()Landroid/net/MacAddress;
    .registers 1

    .line 164
    iget-object p0, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->mDeviceAddress:Landroid/net/MacAddress;

    return-object p0
.end method

.method public getKey()Landroid/os/IBinder;
    .registers 1

    .line 160
    iget-object p0, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->mIBinder:Landroid/os/IBinder;

    return-object p0
.end method

.method public getMessage()Landroid/os/Message;
    .registers 1

    .line 168
    iget-object p0, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->mMessage:Landroid/os/Message;

    invoke-static {p0}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .registers 4

    .line 185
    iget-object v0, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->mIBinder:Landroid/os/IBinder;

    invoke-static {v0}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v0

    const/16 v1, 0x1f

    add-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 186
    iget-object v2, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->mDeviceAddress:Landroid/net/MacAddress;

    invoke-static {v2}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 187
    iget-object p0, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->mMessage:Landroid/os/Message;

    invoke-static {p0}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 193
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Approver {IBinder="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 194
    iget-object v1, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->mIBinder:Landroid/os/IBinder;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", Peer="

    .line 195
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->mDeviceAddress:Landroid/net/MacAddress;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", Message="

    .line 196
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;->mMessage:Landroid/os/Message;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 197
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
