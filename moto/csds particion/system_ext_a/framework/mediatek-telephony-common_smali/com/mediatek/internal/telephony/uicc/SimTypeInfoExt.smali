.class public Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;
.super Ljava/lang/Object;
.source "SimTypeInfoExt.java"


# instance fields
.field private blacklist mCurrentType:I

.field private blacklist mSource:I

.field private blacklist mSupport:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->mSupport:I

    .line 12
    iput v0, p0, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->mCurrentType:I

    .line 13
    iput v0, p0, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->mSource:I

    .line 14
    return-void
.end method

.method public static blacklist createFromParcel(Landroid/os/Parcel;)Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;
    .registers 3
    .param p0, "source"    # Landroid/os/Parcel;

    .line 17
    new-instance v0, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;

    invoke-direct {v0}, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;-><init>()V

    .line 19
    .local v0, "instance":Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, v0, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->mSupport:I

    .line 20
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, v0, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->mCurrentType:I

    .line 21
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, v0, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->mSource:I

    .line 22
    return-object v0
.end method


# virtual methods
.method public blacklist getCurrentType()I
    .registers 2

    .line 49
    iget v0, p0, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->mCurrentType:I

    return v0
.end method

.method public blacklist getSource()I
    .registers 2

    .line 53
    iget v0, p0, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->mSource:I

    return v0
.end method

.method public blacklist getSupport()I
    .registers 2

    .line 45
    iget v0, p0, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->mSupport:I

    return v0
.end method

.method public blacklist setCurrentType(I)V
    .registers 2
    .param p1, "currentType"    # I

    .line 37
    iput p1, p0, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->mCurrentType:I

    .line 38
    return-void
.end method

.method public blacklist setSource(I)V
    .registers 2
    .param p1, "source"    # I

    .line 41
    iput p1, p0, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->mSource:I

    .line 42
    return-void
.end method

.method public blacklist setSupport(I)V
    .registers 2
    .param p1, "support"    # I

    .line 33
    iput p1, p0, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->mSupport:I

    .line 34
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 27
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ";support: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->mSupport:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", currentType: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->mCurrentType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", source:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/uicc/SimTypeInfoExt;->mSource:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
