.class public Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation;
.super Ljava/lang/Object;
.source "NpkSecurityAssociation.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public akm:I

.field public cipherType:I

.field public localNanIdentityKey:[B

.field public npk:[B

.field public peerNanIdentityKey:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 28
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public final getStability()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public final readFromParcel(Landroid/os/Parcel;)V
    .registers 8

    .line 56
    const-class v0, [B

    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    .line 57
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    const/4 v3, 0x4

    const v4, 0x7fffffff

    if-lt v2, v3, :cond_9d

    .line 60
    :try_start_10
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_9b

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_23

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_1f

    :goto_1a
    add-int/2addr v1, v2

    .line 74
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 72
    :cond_1f
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_23
    const/16 v3, 0x10

    .line 61
    :try_start_25
    filled-new-array {v3}, [I

    move-result-object v5

    invoke-virtual {p1, v0, v5}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    iput-object v5, p0, Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation;->peerNanIdentityKey:[B

    .line 62
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v5
    :try_end_35
    .catchall {:try_start_25 .. :try_end_35} :catchall_9b

    sub-int/2addr v5, v1

    if-lt v5, v2, :cond_40

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_3c

    goto :goto_1a

    .line 72
    :cond_3c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 63
    :cond_40
    :try_start_40
    filled-new-array {v3}, [I

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    iput-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation;->localNanIdentityKey:[B

    .line 64
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_50
    .catchall {:try_start_40 .. :try_end_50} :catchall_9b

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_5b

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_57

    goto :goto_1a

    .line 72
    :cond_57
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_5b
    const/16 v3, 0x20

    .line 65
    :try_start_5d
    filled-new-array {v3}, [I

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation;->npk:[B

    .line 66
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_6d
    .catchall {:try_start_5d .. :try_end_6d} :catchall_9b

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_78

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_74

    goto :goto_1a

    .line 72
    :cond_74
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 67
    :cond_78
    :try_start_78
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation;->akm:I

    .line 68
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0
    :try_end_82
    .catchall {:try_start_78 .. :try_end_82} :catchall_9b

    sub-int/2addr v0, v1

    if-lt v0, v2, :cond_8d

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_89

    goto :goto_1a

    .line 72
    :cond_89
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 69
    :cond_8d
    :try_start_8d
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation;->cipherType:I
    :try_end_93
    .catchall {:try_start_8d .. :try_end_93} :catchall_9b

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_97

    goto :goto_1a

    .line 72
    :cond_97
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_9b
    move-exception p0

    goto :goto_a5

    .line 59
    :cond_9d
    :try_start_9d
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v0, "Parcelable too small"

    invoke-direct {p0, v0}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_a5
    .catchall {:try_start_9d .. :try_end_a5} :catchall_9b

    :goto_a5
    sub-int/2addr v4, v2

    if-le v1, v4, :cond_ac

    .line 72
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_ac
    add-int/2addr v1, v2

    .line 74
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 75
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 7

    .line 42
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 43
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 44
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation;->peerNanIdentityKey:[B

    const/16 v2, 0x10

    filled-new-array {v2}, [I

    move-result-object v3

    invoke-virtual {p1, v1, p2, v3}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 45
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation;->localNanIdentityKey:[B

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v1, p2, v2}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 46
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation;->npk:[B

    const/16 v2, 0x20

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v1, p2, v2}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 47
    iget p2, p0, Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation;->akm:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 48
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NpkSecurityAssociation;->cipherType:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 49
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 50
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 51
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 52
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
