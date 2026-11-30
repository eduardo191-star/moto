.class Lcom/android/server/wifi/WlanWakeReasonAndCounts$1;
.super Ljava/lang/Object;
.source "WlanWakeReasonAndCounts.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/server/wifi/WlanWakeReasonAndCounts;
    .registers 3

    .line 133
    new-instance p0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;

    invoke-direct {p0}, Lcom/android/server/wifi/WlanWakeReasonAndCounts;-><init>()V

    .line 134
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->totalCmdEventWake:I

    .line 135
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->totalDriverFwLocalWake:I

    .line 136
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->totalRxDataWake:I

    .line 138
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->rxUnicast:I

    .line 139
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->rxMulticast:I

    .line 140
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->rxBroadcast:I

    .line 142
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->icmp:I

    .line 143
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->icmp6:I

    .line 144
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->icmp6Ra:I

    .line 145
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->icmp6Na:I

    .line 146
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->icmp6Ns:I

    .line 148
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->ipv4RxMulticast:I

    .line 149
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->ipv6Multicast:I

    .line 150
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->otherRxMulticast:I

    .line 151
    iget-object v0, p0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->cmdEventWakeCntArray:[I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readIntArray([I)V

    .line 152
    iget-object v0, p0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->driverFWLocalWakeCntArray:[I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readIntArray([I)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 131
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WlanWakeReasonAndCounts$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/server/wifi/WlanWakeReasonAndCounts;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/server/wifi/WlanWakeReasonAndCounts;
    .registers 2

    .line 161
    new-array p0, p1, [Lcom/android/server/wifi/WlanWakeReasonAndCounts;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 131
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WlanWakeReasonAndCounts$1;->newArray(I)[Lcom/android/server/wifi/WlanWakeReasonAndCounts;

    move-result-object p0

    return-object p0
.end method
