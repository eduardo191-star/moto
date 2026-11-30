.class public Lcom/mediatek/capctrl/aidl/CertResponse;
.super Ljava/lang/Object;
.source "CertResponse.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mediatek/capctrl/aidl/CertResponse;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "CertResponse"


# instance fields
.field public mCustId:I

.field public mError:I

.field public mRnd:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 58
    new-instance v0, Lcom/mediatek/capctrl/aidl/CertResponse$1;

    invoke-direct {v0}, Lcom/mediatek/capctrl/aidl/CertResponse$1;-><init>()V

    sput-object v0, Lcom/mediatek/capctrl/aidl/CertResponse;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    return-void
.end method

.method public constructor <init>(I[BI)V
    .registers 5
    .param p1, "error"    # I
    .param p2, "rnd"    # [B
    .param p3, "custId"    # I

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput p1, p0, Lcom/mediatek/capctrl/aidl/CertResponse;->mError:I

    .line 54
    invoke-virtual {p2}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/mediatek/capctrl/aidl/CertResponse;->mRnd:[B

    .line 55
    iput p3, p0, Lcom/mediatek/capctrl/aidl/CertResponse;->mCustId:I

    .line 56
    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 2
    .param p1, "in"    # Landroid/os/Parcel;

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    invoke-virtual {p0, p1}, Lcom/mediatek/capctrl/aidl/CertResponse;->readFromParcel(Landroid/os/Parcel;)V

    .line 72
    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/mediatek/capctrl/aidl/CertResponse-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/capctrl/aidl/CertResponse;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    .line 89
    const/4 v0, 0x0

    return v0
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 75
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/capctrl/aidl/CertResponse;->mError:I

    .line 76
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/capctrl/aidl/CertResponse;->mRnd:[B

    .line 77
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/capctrl/aidl/CertResponse;->mCustId:I

    .line 78
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 95
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "CertResponse"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    iget v1, p0, Lcom/mediatek/capctrl/aidl/CertResponse;->mError:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 97
    iget-object v1, p0, Lcom/mediatek/capctrl/aidl/CertResponse;->mRnd:[B

    if-eqz v1, :cond_23

    .line 98
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_14
    iget-object v2, p0, Lcom/mediatek/capctrl/aidl/CertResponse;->mRnd:[B

    array-length v2, v2

    if-ge v1, v2, :cond_23

    .line 99
    iget-object v2, p0, Lcom/mediatek/capctrl/aidl/CertResponse;->mRnd:[B

    aget-byte v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 98
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 102
    .end local v1    # "i":I
    :cond_23
    iget v1, p0, Lcom/mediatek/capctrl/aidl/CertResponse;->mCustId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 103
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "out"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 82
    iget v0, p0, Lcom/mediatek/capctrl/aidl/CertResponse;->mError:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 83
    iget-object v0, p0, Lcom/mediatek/capctrl/aidl/CertResponse;->mRnd:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 84
    iget v0, p0, Lcom/mediatek/capctrl/aidl/CertResponse;->mCustId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 85
    return-void
.end method
