.class public Lcom/mediatek/capctrl/aidl/CertRequestInfo;
.super Ljava/lang/Object;
.source "CertRequestInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mediatek/capctrl/aidl/CertRequestInfo;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "CertRequest"


# instance fields
.field public mCallerId:I

.field public mCert:[B

.field public mMsg:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 57
    new-instance v0, Lcom/mediatek/capctrl/aidl/CertRequestInfo$1;

    invoke-direct {v0}, Lcom/mediatek/capctrl/aidl/CertRequestInfo$1;-><init>()V

    sput-object v0, Lcom/mediatek/capctrl/aidl/CertRequestInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    return-void
.end method

.method public constructor <init>(I[B[B)V
    .registers 5
    .param p1, "callerId"    # I
    .param p2, "cert"    # [B
    .param p3, "msg"    # [B

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput p1, p0, Lcom/mediatek/capctrl/aidl/CertRequestInfo;->mCallerId:I

    .line 53
    invoke-virtual {p2}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/mediatek/capctrl/aidl/CertRequestInfo;->mCert:[B

    .line 54
    invoke-virtual {p3}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/mediatek/capctrl/aidl/CertRequestInfo;->mMsg:[B

    .line 55
    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 2
    .param p1, "in"    # Landroid/os/Parcel;

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    invoke-virtual {p0, p1}, Lcom/mediatek/capctrl/aidl/CertRequestInfo;->readFromParcel(Landroid/os/Parcel;)V

    .line 71
    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/mediatek/capctrl/aidl/CertRequestInfo-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/capctrl/aidl/CertRequestInfo;-><init>(Landroid/os/Parcel;)V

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

    iput v0, p0, Lcom/mediatek/capctrl/aidl/CertRequestInfo;->mCallerId:I

    .line 75
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/capctrl/aidl/CertRequestInfo;->mCert:[B

    .line 76
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/capctrl/aidl/CertRequestInfo;->mMsg:[B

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
    const-string v1, "CertRequest"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    iget v1, p0, Lcom/mediatek/capctrl/aidl/CertRequestInfo;->mCallerId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 96
    iget-object v1, p0, Lcom/mediatek/capctrl/aidl/CertRequestInfo;->mCert:[B

    if-eqz v1, :cond_23

    .line 97
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_14
    iget-object v2, p0, Lcom/mediatek/capctrl/aidl/CertRequestInfo;->mCert:[B

    array-length v2, v2

    if-ge v1, v2, :cond_23

    .line 98
    iget-object v2, p0, Lcom/mediatek/capctrl/aidl/CertRequestInfo;->mCert:[B

    aget-byte v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 97
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 101
    .end local v1    # "i":I
    :cond_23
    iget-object v1, p0, Lcom/mediatek/capctrl/aidl/CertRequestInfo;->mMsg:[B

    if-eqz v1, :cond_37

    .line 102
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_28
    iget-object v2, p0, Lcom/mediatek/capctrl/aidl/CertRequestInfo;->mMsg:[B

    array-length v2, v2

    if-ge v1, v2, :cond_37

    .line 103
    iget-object v2, p0, Lcom/mediatek/capctrl/aidl/CertRequestInfo;->mMsg:[B

    aget-byte v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 102
    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 106
    .end local v1    # "i":I
    :cond_37
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "out"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 81
    iget v0, p0, Lcom/mediatek/capctrl/aidl/CertRequestInfo;->mCallerId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 82
    iget-object v0, p0, Lcom/mediatek/capctrl/aidl/CertRequestInfo;->mCert:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 83
    iget-object v0, p0, Lcom/mediatek/capctrl/aidl/CertRequestInfo;->mMsg:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 84
    return-void
.end method
