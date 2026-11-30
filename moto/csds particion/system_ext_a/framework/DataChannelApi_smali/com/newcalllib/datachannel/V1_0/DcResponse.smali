.class public Lcom/newcalllib/datachannel/V1_0/DcResponse;
.super Ljava/lang/Object;
.source "DcResponse.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/newcalllib/datachannel/V1_0/DcResponse;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "DcResponse"


# instance fields
.field public mCapMask:I

.field public mDevId:[B

.field public mError:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 57
    new-instance v0, Lcom/newcalllib/datachannel/V1_0/DcResponse$1;

    invoke-direct {v0}, Lcom/newcalllib/datachannel/V1_0/DcResponse$1;-><init>()V

    sput-object v0, Lcom/newcalllib/datachannel/V1_0/DcResponse;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    return-void
.end method

.method public constructor <init>(I[BI)V
    .registers 5
    .param p1, "error"    # I
    .param p2, "devId"    # [B
    .param p3, "capMask"    # I

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput p1, p0, Lcom/newcalllib/datachannel/V1_0/DcResponse;->mError:I

    .line 53
    invoke-virtual {p2}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/newcalllib/datachannel/V1_0/DcResponse;->mDevId:[B

    .line 54
    iput p3, p0, Lcom/newcalllib/datachannel/V1_0/DcResponse;->mCapMask:I

    .line 55
    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 2
    .param p1, "in"    # Landroid/os/Parcel;

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    invoke-virtual {p0, p1}, Lcom/newcalllib/datachannel/V1_0/DcResponse;->readFromParcel(Landroid/os/Parcel;)V

    .line 71
    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/newcalllib/datachannel/V1_0/DcResponse-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/newcalllib/datachannel/V1_0/DcResponse;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    .line 88
    const/4 v0, 0x0

    return v0
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 74
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/newcalllib/datachannel/V1_0/DcResponse;->mError:I

    .line 75
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/newcalllib/datachannel/V1_0/DcResponse;->mDevId:[B

    .line 76
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/newcalllib/datachannel/V1_0/DcResponse;->mCapMask:I

    .line 77
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 93
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 94
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "DcResponse"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    iget v1, p0, Lcom/newcalllib/datachannel/V1_0/DcResponse;->mError:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 96
    iget-object v1, p0, Lcom/newcalllib/datachannel/V1_0/DcResponse;->mDevId:[B

    if-eqz v1, :cond_23

    .line 97
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_14
    iget-object v2, p0, Lcom/newcalllib/datachannel/V1_0/DcResponse;->mDevId:[B

    array-length v2, v2

    if-ge v1, v2, :cond_23

    .line 98
    iget-object v2, p0, Lcom/newcalllib/datachannel/V1_0/DcResponse;->mDevId:[B

    aget-byte v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 97
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 101
    .end local v1    # "i":I
    :cond_23
    iget v1, p0, Lcom/newcalllib/datachannel/V1_0/DcResponse;->mCapMask:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 102
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "out"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 81
    iget v0, p0, Lcom/newcalllib/datachannel/V1_0/DcResponse;->mError:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 82
    iget-object v0, p0, Lcom/newcalllib/datachannel/V1_0/DcResponse;->mDevId:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 83
    iget v0, p0, Lcom/newcalllib/datachannel/V1_0/DcResponse;->mCapMask:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 84
    return-void
.end method
