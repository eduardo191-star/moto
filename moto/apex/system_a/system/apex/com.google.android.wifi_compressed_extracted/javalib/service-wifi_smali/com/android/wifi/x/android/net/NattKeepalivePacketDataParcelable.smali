.class public Lcom/android/wifi/x/android/net/NattKeepalivePacketDataParcelable;
.super Ljava/lang/Object;
.source "NattKeepalivePacketDataParcelable.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public dstAddress:[B

.field public dstPort:I

.field public srcAddress:[B

.field public srcPort:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 16
    new-instance v0, Lcom/android/wifi/x/android/net/NattKeepalivePacketDataParcelable$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/net/NattKeepalivePacketDataParcelable$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/net/NattKeepalivePacketDataParcelable;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 13
    iput v0, p0, Lcom/android/wifi/x/android/net/NattKeepalivePacketDataParcelable;->srcPort:I

    .line 15
    iput v0, p0, Lcom/android/wifi/x/android/net/NattKeepalivePacketDataParcelable;->dstPort:I

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public final readFromParcel(Landroid/os/Parcel;)V
    .registers 6

    .line 43
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 44
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_70

    .line 47
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_6e

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 59
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 57
    :cond_1d
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 48
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/net/NattKeepalivePacketDataParcelable;->srcAddress:[B

    .line 49
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_6e

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 57
    :cond_32
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 50
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/net/NattKeepalivePacketDataParcelable;->srcPort:I

    .line 51
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_6e

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 57
    :cond_47
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 52
    :cond_4b
    :try_start_4b
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/wifi/x/android/net/NattKeepalivePacketDataParcelable;->dstAddress:[B

    .line 53
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_55
    .catchall {:try_start_4b .. :try_end_55} :catchall_6e

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_60

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_5c

    goto :goto_18

    .line 57
    :cond_5c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 54
    :cond_60
    :try_start_60
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/wifi/x/android/net/NattKeepalivePacketDataParcelable;->dstPort:I
    :try_end_66
    .catchall {:try_start_60 .. :try_end_66} :catchall_6e

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_6a

    goto :goto_18

    .line 57
    :cond_6a
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_6e
    move-exception p0

    goto :goto_78

    .line 46
    :cond_70
    :try_start_70
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_78
    .catchall {:try_start_70 .. :try_end_78} :catchall_6e

    :goto_78
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_7f

    .line 57
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_7f
    add-int/2addr v0, v1

    .line 59
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 60
    throw p0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 64
    new-instance v0, Ljava/util/StringJoiner;

    const-string v1, "{"

    const-string v2, "}"

    const-string v3, ", "

    invoke-direct {v0, v3, v1, v2}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    .line 65
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "srcAddress: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/wifi/x/android/net/NattKeepalivePacketDataParcelable;->srcAddress:[B

    invoke-static {v2}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 66
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "srcPort: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/wifi/x/android/net/NattKeepalivePacketDataParcelable;->srcPort:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 67
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "dstAddress: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/wifi/x/android/net/NattKeepalivePacketDataParcelable;->dstAddress:[B

    invoke-static {v2}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 68
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "dstPort: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/wifi/x/android/net/NattKeepalivePacketDataParcelable;->dstPort:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 69
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "NattKeepalivePacketDataParcelable"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 30
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p2

    const/4 v0, 0x0

    .line 31
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 32
    iget-object v0, p0, Lcom/android/wifi/x/android/net/NattKeepalivePacketDataParcelable;->srcAddress:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 33
    iget v0, p0, Lcom/android/wifi/x/android/net/NattKeepalivePacketDataParcelable;->srcPort:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 34
    iget-object v0, p0, Lcom/android/wifi/x/android/net/NattKeepalivePacketDataParcelable;->dstAddress:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 35
    iget p0, p0, Lcom/android/wifi/x/android/net/NattKeepalivePacketDataParcelable;->dstPort:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 36
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 37
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, p2

    .line 38
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 39
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
