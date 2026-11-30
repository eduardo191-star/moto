.class public Lcom/mediatek/capctrl/aidl/EnableCapabilityRequestInfo;
.super Ljava/lang/Object;
.source "EnableCapabilityRequestInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mediatek/capctrl/aidl/EnableCapabilityRequestInfo;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "EnableCapabilityReqInfo"


# instance fields
.field public mCallerId:I

.field public mFeatureName:Ljava/lang/String;

.field public mToActive:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 54
    new-instance v0, Lcom/mediatek/capctrl/aidl/EnableCapabilityRequestInfo$1;

    invoke-direct {v0}, Lcom/mediatek/capctrl/aidl/EnableCapabilityRequestInfo$1;-><init>()V

    sput-object v0, Lcom/mediatek/capctrl/aidl/EnableCapabilityRequestInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 2
    .param p1, "in"    # Landroid/os/Parcel;

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    invoke-virtual {p0, p1}, Lcom/mediatek/capctrl/aidl/EnableCapabilityRequestInfo;->readFromParcel(Landroid/os/Parcel;)V

    .line 69
    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/mediatek/capctrl/aidl/EnableCapabilityRequestInfo-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/capctrl/aidl/EnableCapabilityRequestInfo;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .param p1, "featureName"    # Ljava/lang/String;
    .param p2, "callerId"    # I
    .param p3, "toActive"    # I

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Lcom/mediatek/capctrl/aidl/EnableCapabilityRequestInfo;->mFeatureName:Ljava/lang/String;

    .line 50
    iput p2, p0, Lcom/mediatek/capctrl/aidl/EnableCapabilityRequestInfo;->mCallerId:I

    .line 51
    iput p3, p0, Lcom/mediatek/capctrl/aidl/EnableCapabilityRequestInfo;->mToActive:I

    .line 52
    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    .line 86
    const/4 v0, 0x0

    return v0
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 72
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/capctrl/aidl/EnableCapabilityRequestInfo;->mFeatureName:Ljava/lang/String;

    .line 73
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/capctrl/aidl/EnableCapabilityRequestInfo;->mCallerId:I

    .line 74
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/capctrl/aidl/EnableCapabilityRequestInfo;->mToActive:I

    .line 75
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "EnableCapabilityReqInfo feature name: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/capctrl/aidl/EnableCapabilityRequestInfo;->mFeatureName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "Caller Id: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/capctrl/aidl/EnableCapabilityRequestInfo;->mCallerId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " toActive: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/capctrl/aidl/EnableCapabilityRequestInfo;->mToActive:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "out"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 79
    iget-object v0, p0, Lcom/mediatek/capctrl/aidl/EnableCapabilityRequestInfo;->mFeatureName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 80
    iget v0, p0, Lcom/mediatek/capctrl/aidl/EnableCapabilityRequestInfo;->mCallerId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 81
    iget v0, p0, Lcom/mediatek/capctrl/aidl/EnableCapabilityRequestInfo;->mToActive:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 82
    return-void
.end method
