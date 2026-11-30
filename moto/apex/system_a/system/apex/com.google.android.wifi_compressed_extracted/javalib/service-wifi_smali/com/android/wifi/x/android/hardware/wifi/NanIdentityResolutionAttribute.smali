.class public Lcom/android/wifi/x/android/hardware/wifi/NanIdentityResolutionAttribute;
.super Ljava/lang/Object;
.source "NanIdentityResolutionAttribute.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field public nonce:[B

.field public tag:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 22
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/NanIdentityResolutionAttribute$1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/NanIdentityResolutionAttribute$1;-><init>()V

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/NanIdentityResolutionAttribute;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 14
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

    .line 47
    const-class v0, [B

    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    .line 48
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    const/4 v3, 0x4

    const v4, 0x7fffffff

    if-lt v2, v3, :cond_56

    .line 51
    :try_start_10
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v3
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_54

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_23

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_1f

    :goto_1a
    add-int/2addr v1, v2

    .line 59
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 57
    :cond_1f
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_23
    const/16 v3, 0x8

    .line 52
    :try_start_25
    filled-new-array {v3}, [I

    move-result-object v5

    invoke-virtual {p1, v0, v5}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    iput-object v5, p0, Lcom/android/wifi/x/android/hardware/wifi/NanIdentityResolutionAttribute;->nonce:[B

    .line 53
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v5
    :try_end_35
    .catchall {:try_start_25 .. :try_end_35} :catchall_54

    sub-int/2addr v5, v1

    if-lt v5, v2, :cond_40

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_3c

    goto :goto_1a

    .line 57
    :cond_3c
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 54
    :cond_40
    :try_start_40
    filled-new-array {v3}, [I

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanIdentityResolutionAttribute;->tag:[B
    :try_end_4c
    .catchall {:try_start_40 .. :try_end_4c} :catchall_54

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_50

    goto :goto_1a

    .line 57
    :cond_50
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_54
    move-exception p0

    goto :goto_5e

    .line 50
    :cond_56
    :try_start_56
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v0, "Parcelable too small"

    invoke-direct {p0, v0}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_5e
    .catchall {:try_start_56 .. :try_end_5e} :catchall_54

    :goto_5e
    sub-int/2addr v4, v2

    if-le v1, v4, :cond_65

    .line 57
    invoke-static {}, Lcom/android/wifi/x/android/hardware/wifi/Ssid$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_65
    add-int/2addr v1, v2

    .line 59
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 60
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 7

    .line 36
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 37
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 38
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/NanIdentityResolutionAttribute;->nonce:[B

    const/16 v2, 0x8

    filled-new-array {v2}, [I

    move-result-object v3

    invoke-virtual {p1, v1, p2, v3}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 39
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/NanIdentityResolutionAttribute;->tag:[B

    filled-new-array {v2}, [I

    move-result-object v1

    invoke-virtual {p1, p0, p2, v1}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 40
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 41
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 42
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 43
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
