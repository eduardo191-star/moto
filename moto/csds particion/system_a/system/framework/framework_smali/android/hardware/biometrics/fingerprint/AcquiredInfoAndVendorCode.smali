.class public final Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;
.super Ljava/lang/Object;
.source "AcquiredInfoAndVendorCode.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode$Tag;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist acquiredInfo:I = 0x0

.field public static final blacklist vendorCode:I = 0x1


# instance fields
.field private blacklist _tag:I

.field private blacklist _value:Ljava/lang/Object;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 71
    new-instance v0, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode$1;

    invoke-direct {v0}, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode$1;-><init>()V

    sput-object v0, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 3

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const/4 v0, 0x0

    .line 17
    .local v0, "_value":B
    const/4 v1, 0x0

    iput v1, p0, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->_tag:I

    .line 18
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    iput-object v1, p0, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->_value:Ljava/lang/Object;

    .line 19
    return-void
.end method

.method private constructor blacklist <init>(ILjava/lang/Object;)V
    .registers 3
    .param p1, "_tag"    # I
    .param p2, "_value"    # Ljava/lang/Object;

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput p1, p0, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->_tag:I

    .line 27
    iput-object p2, p0, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->_value:Ljava/lang/Object;

    .line 28
    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 2
    .param p1, "_aidl_parcel"    # Landroid/os/Parcel;

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    invoke-virtual {p0, p1}, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->readFromParcel(Landroid/os/Parcel;)V

    .line 23
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private blacklist _assertTag(I)V
    .registers 5
    .param p1, "tag"    # I

    .line 122
    invoke-virtual {p0}, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->getTag()I

    move-result v0

    if-ne v0, p1, :cond_7

    .line 125
    return-void

    .line 123
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bad access: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0, p1}, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->_tagString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->getTag()I

    move-result v2

    invoke-direct {p0, v2}, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->_tagString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " is available."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist _set(ILjava/lang/Object;)V
    .registers 3
    .param p1, "_tag"    # I
    .param p2, "_value"    # Ljava/lang/Object;

    .line 136
    iput p1, p0, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->_tag:I

    .line 137
    iput-object p2, p0, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->_value:Ljava/lang/Object;

    .line 138
    return-void
.end method

.method private blacklist _tagString(I)Ljava/lang/String;
    .registers 5
    .param p1, "_tag"    # I

    .line 128
    packed-switch p1, :pswitch_data_24

    .line 132
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "unknown field: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 130
    :pswitch_1d
    const-string/jumbo v0, "vendorCode"

    return-object v0

    .line 129
    :pswitch_21
    const-string v0, "acquiredInfo"

    return-object v0

    :pswitch_data_24
    .packed-switch 0x0
        :pswitch_21
        :pswitch_1d
    .end packed-switch
.end method

.method public static blacklist acquiredInfo(B)Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;
    .registers 4
    .param p0, "_value"    # B

    .line 38
    new-instance v0, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;

    const/4 v1, 0x0

    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;-><init>(ILjava/lang/Object;)V

    return-object v0
.end method

.method public static blacklist vendorCode(I)Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;
    .registers 4
    .param p0, "_value"    # I

    .line 54
    new-instance v0, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;

    const/4 v1, 0x1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;-><init>(ILjava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 115
    const/4 v0, 0x0

    .line 116
    .local v0, "_mask":I
    invoke-virtual {p0}, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->getTag()I

    .line 118
    return v0
.end method

.method public blacklist getAcquiredInfo()B
    .registers 2

    .line 42
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->_assertTag(I)V

    .line 43
    iget-object v0, p0, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->_value:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Byte;

    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    return v0
.end method

.method public final whitelist getStability()I
    .registers 2

    .line 68
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist getTag()I
    .registers 2

    .line 31
    iget v0, p0, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->_tag:I

    return v0
.end method

.method public blacklist getVendorCode()I
    .registers 2

    .line 58
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->_assertTag(I)V

    .line 59
    iget-object v0, p0, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->_value:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public blacklist readFromParcel(Landroid/os/Parcel;)V
    .registers 6
    .param p1, "_aidl_parcel"    # Landroid/os/Parcel;

    .line 97
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 98
    .local v0, "_aidl_tag":I
    packed-switch v0, :pswitch_data_3a

    .line 110
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "union: unknown tag: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 106
    :pswitch_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 107
    .local v1, "_aidl_value":I
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {p0, v0, v2}, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->_set(ILjava/lang/Object;)V

    .line 108
    return-void

    .line 101
    .end local v1    # "_aidl_value":I
    :pswitch_2d
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v1

    .line 102
    .local v1, "_aidl_value":B
    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-direct {p0, v0, v2}, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->_set(ILjava/lang/Object;)V

    .line 103
    return-void

    nop

    :pswitch_data_3a
    .packed-switch 0x0
        :pswitch_2d
        :pswitch_21
    .end packed-switch
.end method

.method public blacklist setAcquiredInfo(B)V
    .registers 4
    .param p1, "_value"    # B

    .line 47
    const/4 v0, 0x0

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->_set(ILjava/lang/Object;)V

    .line 48
    return-void
.end method

.method public blacklist setVendorCode(I)V
    .registers 4
    .param p1, "_value"    # I

    .line 63
    const/4 v0, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->_set(ILjava/lang/Object;)V

    .line 64
    return-void
.end method

.method public final whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "_aidl_parcel"    # Landroid/os/Parcel;
    .param p2, "_aidl_flag"    # I

    .line 84
    iget v0, p0, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->_tag:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 85
    iget v0, p0, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->_tag:I

    packed-switch v0, :pswitch_data_1c

    goto :goto_1b

    .line 90
    :pswitch_b
    invoke-virtual {p0}, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->getVendorCode()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_1b

    .line 87
    :pswitch_13
    invoke-virtual {p0}, Landroid/hardware/biometrics/fingerprint/AcquiredInfoAndVendorCode;->getAcquiredInfo()B

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByte(B)V

    .line 88
    nop

    .line 93
    :goto_1b
    return-void

    :pswitch_data_1c
    .packed-switch 0x0
        :pswitch_13
        :pswitch_b
    .end packed-switch
.end method
