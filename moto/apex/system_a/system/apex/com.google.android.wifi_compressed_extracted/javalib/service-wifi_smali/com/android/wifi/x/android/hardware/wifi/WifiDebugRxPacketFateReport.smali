.class public Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRxPacketFateReport;
.super Ljava/lang/Object;
.source "WifiDebugRxPacketFateReport.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public fate:I

.field public frameInfo:Lcom/android/wifi/x/android/hardware/wifi/WifiDebugPacketFateFrameInfo;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 17
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRxPacketFateReport$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRxPacketFateReport$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRxPacketFateReport;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 3

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return p0

    .line 65
    :cond_4
    instance-of v0, p1, Landroid/os/Parcelable;

    if-eqz v0, :cond_e

    .line 66
    check-cast p1, Landroid/os/Parcelable;

    invoke-interface {p1}, Landroid/os/Parcelable;->describeContents()I

    move-result p0

    :cond_e
    return p0
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    .line 60
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRxPacketFateReport;->frameInfo:Lcom/android/wifi/x/android/hardware/wifi/WifiDebugPacketFateFrameInfo;

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRxPacketFateReport;->describeContents(Ljava/lang/Object;)I

    move-result p0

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

    .line 42
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 43
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_4a

    .line 46
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_48

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 54
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 52
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 47
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRxPacketFateReport;->fate:I

    .line 48
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_48

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 52
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 49
    :cond_36
    :try_start_36
    sget-object v2, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugPacketFateFrameInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugPacketFateFrameInfo;

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRxPacketFateReport;->frameInfo:Lcom/android/wifi/x/android/hardware/wifi/WifiDebugPacketFateFrameInfo;
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_48

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_44

    goto :goto_18

    .line 52
    :cond_44
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_48
    move-exception p0

    goto :goto_52

    .line 45
    :cond_4a
    :try_start_4a
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_52
    .catchall {:try_start_4a .. :try_end_52} :catchall_48

    :goto_52
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_59

    .line 52
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_59
    add-int/2addr v0, v1

    .line 54
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 55
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 31
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 32
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 33
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRxPacketFateReport;->fate:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 34
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/WifiDebugRxPacketFateReport;->frameInfo:Lcom/android/wifi/x/android/hardware/wifi/WifiDebugPacketFateFrameInfo;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 35
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 36
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 37
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 38
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
