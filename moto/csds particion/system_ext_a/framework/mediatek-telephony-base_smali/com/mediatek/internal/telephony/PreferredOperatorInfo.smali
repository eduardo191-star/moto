.class public Lcom/mediatek/internal/telephony/PreferredOperatorInfo;
.super Ljava/lang/Object;
.source "PreferredOperatorInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mediatek/internal/telephony/PreferredOperatorInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blacklist mAcessTech:I

.field private blacklist mName:Ljava/lang/String;

.field private blacklist mNumeric:Ljava/lang/String;

.field private blacklist mPriority:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 111
    new-instance v0, Lcom/mediatek/internal/telephony/PreferredOperatorInfo$1;

    invoke-direct {v0}, Lcom/mediatek/internal/telephony/PreferredOperatorInfo$1;-><init>()V

    sput-object v0, Lcom/mediatek/internal/telephony/PreferredOperatorInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 105
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/PreferredOperatorInfo;->mName:Ljava/lang/String;

    .line 106
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/PreferredOperatorInfo;->mNumeric:Ljava/lang/String;

    .line 107
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/internal/telephony/PreferredOperatorInfo;->mAcessTech:I

    .line 108
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/internal/telephony/PreferredOperatorInfo;->mPriority:I

    .line 109
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Lcom/mediatek/internal/telephony/PreferredOperatorInfo-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/PreferredOperatorInfo;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;II)V
    .registers 5
    .param p1, "operatorAlphaLong"    # Ljava/lang/String;
    .param p2, "mNumeric"    # Ljava/lang/String;
    .param p3, "mAcessTech"    # I
    .param p4, "mPriority"    # I

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    iput-object p1, p0, Lcom/mediatek/internal/telephony/PreferredOperatorInfo;->mName:Ljava/lang/String;

    .line 99
    iput-object p2, p0, Lcom/mediatek/internal/telephony/PreferredOperatorInfo;->mNumeric:Ljava/lang/String;

    .line 100
    iput p3, p0, Lcom/mediatek/internal/telephony/PreferredOperatorInfo;->mAcessTech:I

    .line 101
    iput p4, p0, Lcom/mediatek/internal/telephony/PreferredOperatorInfo;->mPriority:I

    .line 102
    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 127
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getAccessTechnology()I
    .registers 2

    .line 52
    iget v0, p0, Lcom/mediatek/internal/telephony/PreferredOperatorInfo;->mAcessTech:I

    return v0
.end method

.method public blacklist getOperatorAlphaName()Ljava/lang/String;
    .registers 2

    .line 37
    iget-object v0, p0, Lcom/mediatek/internal/telephony/PreferredOperatorInfo;->mName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getOperatorNumeric()Ljava/lang/String;
    .registers 2

    .line 44
    iget-object v0, p0, Lcom/mediatek/internal/telephony/PreferredOperatorInfo;->mNumeric:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getPriority()I
    .registers 2

    .line 59
    iget v0, p0, Lcom/mediatek/internal/telephony/PreferredOperatorInfo;->mPriority:I

    return v0
.end method

.method public blacklist setAccessTechnology(I)V
    .registers 2
    .param p1, "mAcessTech"    # I

    .line 83
    iput p1, p0, Lcom/mediatek/internal/telephony/PreferredOperatorInfo;->mAcessTech:I

    .line 84
    return-void
.end method

.method public blacklist setOperatorAlphaName(Ljava/lang/String;)V
    .registers 2
    .param p1, "mName"    # Ljava/lang/String;

    .line 67
    iput-object p1, p0, Lcom/mediatek/internal/telephony/PreferredOperatorInfo;->mName:Ljava/lang/String;

    .line 68
    return-void
.end method

.method public blacklist setOperatorNumeric(Ljava/lang/String;)V
    .registers 2
    .param p1, "mNumeric"    # Ljava/lang/String;

    .line 74
    iput-object p1, p0, Lcom/mediatek/internal/telephony/PreferredOperatorInfo;->mNumeric:Ljava/lang/String;

    .line 75
    return-void
.end method

.method public blacklist setPriority(I)V
    .registers 2
    .param p1, "nIndex"    # I

    .line 90
    iput p1, p0, Lcom/mediatek/internal/telephony/PreferredOperatorInfo;->mPriority:I

    .line 91
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 140
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PreferredOperatorInfo: mName: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/PreferredOperatorInfo;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mNumeric: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/PreferredOperatorInfo;->mNumeric:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mAcessTech: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/PreferredOperatorInfo;->mAcessTech:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mPriority: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/PreferredOperatorInfo;->mPriority:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 132
    iget-object v0, p0, Lcom/mediatek/internal/telephony/PreferredOperatorInfo;->mName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 133
    iget-object v0, p0, Lcom/mediatek/internal/telephony/PreferredOperatorInfo;->mNumeric:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 134
    iget v0, p0, Lcom/mediatek/internal/telephony/PreferredOperatorInfo;->mAcessTech:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 135
    iget v0, p0, Lcom/mediatek/internal/telephony/PreferredOperatorInfo;->mPriority:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 136
    return-void
.end method
