.class public Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;
.super Ljava/lang/Object;
.source "WifiDebugHostWakeReasonStats.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public cmdEventWakeCntPerType:[I

.field public driverFwLocalWakeCntPerType:[I

.field public rxIcmpPkWakeDetails:Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxIcmpPacketDetails;

.field public rxMulticastPkWakeDetails:Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxMulticastPacketDetails;

.field public rxPktWakeDetails:Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxPacketDetails;

.field public totalCmdEventWakeCnt:I

.field public totalDriverFwLocalWakeCnt:I

.field public totalRxPacketWakeCnt:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 51
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 24
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->totalCmdEventWakeCnt:I

    .line 37
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->totalDriverFwLocalWakeCnt:I

    .line 45
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->totalRxPacketWakeCnt:I

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 3

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return p0

    .line 119
    :cond_4
    instance-of v0, p1, Landroid/os/Parcelable;

    if-eqz v0, :cond_e

    .line 120
    check-cast p1, Landroid/os/Parcelable;

    invoke-interface {p1}, Landroid/os/Parcelable;->describeContents()I

    move-result p0

    :cond_e
    return p0
.end method


# virtual methods
.method public describeContents()I
    .registers 3

    .line 112
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->rxPktWakeDetails:Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxPacketDetails;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->describeContents(Ljava/lang/Object;)I

    move-result v0

    .line 113
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->rxMulticastPkWakeDetails:Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxMulticastPacketDetails;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 114
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->rxIcmpPkWakeDetails:Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxIcmpPacketDetails;

    invoke-direct {p0, v1}, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->describeContents(Ljava/lang/Object;)I

    move-result p0

    or-int/2addr p0, v0

    return p0
.end method

.method public final getStability()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public final readFromParcel(Landroid/os/Parcel;)V
    .registers 6

    .line 82
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 83
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_d3

    .line 86
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_d1

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 106
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 104
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 87
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->totalCmdEventWakeCnt:I

    .line 88
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_d1

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 104
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 89
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->cmdEventWakeCntPerType:[I

    .line 90
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_d1

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 104
    :cond_47
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 91
    :cond_4b
    :try_start_4b
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->totalDriverFwLocalWakeCnt:I

    .line 92
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_55
    .catchall {:try_start_4b .. :try_end_55} :catchall_d1

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_60

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_5c

    goto :goto_18

    .line 104
    :cond_5c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 93
    :cond_60
    :try_start_60
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->driverFwLocalWakeCntPerType:[I

    .line 94
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_6a
    .catchall {:try_start_60 .. :try_end_6a} :catchall_d1

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_75

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_71

    goto :goto_18

    .line 104
    :cond_71
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 95
    :cond_75
    :try_start_75
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->totalRxPacketWakeCnt:I

    .line 96
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_7f
    .catchall {:try_start_75 .. :try_end_7f} :catchall_d1

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_8a

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_86

    goto :goto_18

    .line 104
    :cond_86
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 97
    :cond_8a
    :try_start_8a
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxPacketDetails;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxPacketDetails;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->rxPktWakeDetails:Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxPacketDetails;

    .line 98
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_98
    .catchall {:try_start_8a .. :try_end_98} :catchall_d1

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a4

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_a0

    goto/16 :goto_18

    .line 104
    :cond_a0
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 99
    :cond_a4
    :try_start_a4
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxMulticastPacketDetails;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxMulticastPacketDetails;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->rxMulticastPkWakeDetails:Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxMulticastPacketDetails;

    .line 100
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_b2
    .catchall {:try_start_a4 .. :try_end_b2} :catchall_d1

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_be

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_ba

    goto/16 :goto_18

    .line 104
    :cond_ba
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 101
    :cond_be
    :try_start_be
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxIcmpPacketDetails;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxIcmpPacketDetails;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->rxIcmpPkWakeDetails:Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxIcmpPacketDetails;
    :try_end_c8
    .catchall {:try_start_be .. :try_end_c8} :catchall_d1

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_cd

    goto/16 :goto_18

    .line 104
    :cond_cd
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_d1
    move-exception p0

    goto :goto_db

    .line 85
    :cond_d3
    :try_start_d3
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_db
    .catchall {:try_start_d3 .. :try_end_db} :catchall_d1

    :goto_db
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_e2

    .line 104
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_e2
    add-int/2addr v0, v1

    .line 106
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 107
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 65
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 66
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 67
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->totalCmdEventWakeCnt:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 68
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->cmdEventWakeCntPerType:[I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 69
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->totalDriverFwLocalWakeCnt:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 70
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->driverFwLocalWakeCntPerType:[I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 71
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->totalRxPacketWakeCnt:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 72
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->rxPktWakeDetails:Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxPacketDetails;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 73
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->rxMulticastPkWakeDetails:Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxMulticastPacketDetails;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 74
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonStats;->rxIcmpPkWakeDetails:Lcom/android/wifi/x/android/hardware/wifi/WifiDebugHostWakeReasonRxIcmpPacketDetails;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 75
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 76
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 77
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 78
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
