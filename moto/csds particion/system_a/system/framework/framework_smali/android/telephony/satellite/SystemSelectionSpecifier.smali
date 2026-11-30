.class public final Landroid/telephony/satellite/SystemSelectionSpecifier;
.super Ljava/lang/Object;
.source "SystemSelectionSpecifier.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/telephony/satellite/SystemSelectionSpecifier;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blacklist mBands:Landroid/util/IntArray;

.field private blacklist mEarfcs:Landroid/util/IntArray;

.field private blacklist mMccMnc:Ljava/lang/String;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 87
    new-instance v0, Landroid/telephony/satellite/SystemSelectionSpecifier$1;

    invoke-direct {v0}, Landroid/telephony/satellite/SystemSelectionSpecifier$1;-><init>()V

    sput-object v0, Landroid/telephony/satellite/SystemSelectionSpecifier;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 2
    .param p1, "in"    # Landroid/os/Parcel;

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    invoke-direct {p0, p1}, Landroid/telephony/satellite/SystemSelectionSpecifier;->readFromParcel(Landroid/os/Parcel;)V

    .line 56
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/telephony/satellite/SystemSelectionSpecifier-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/telephony/satellite/SystemSelectionSpecifier;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Landroid/util/IntArray;Landroid/util/IntArray;)V
    .registers 4
    .param p1, "mccmnc"    # Ljava/lang/String;
    .param p2, "bands"    # Landroid/util/IntArray;
    .param p3, "earfcs"    # Landroid/util/IntArray;

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mMccMnc:Ljava/lang/String;

    .line 50
    iput-object p2, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mBands:Landroid/util/IntArray;

    .line 51
    iput-object p3, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mEarfcs:Landroid/util/IntArray;

    .line 52
    return-void
.end method

.method private blacklist readFromParcel(Landroid/os/Parcel;)V
    .registers 7
    .param p1, "in"    # Landroid/os/Parcel;

    .line 157
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mMccMnc:Ljava/lang/String;

    .line 159
    new-instance v0, Landroid/util/IntArray;

    invoke-direct {v0}, Landroid/util/IntArray;-><init>()V

    iput-object v0, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mBands:Landroid/util/IntArray;

    .line 160
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 161
    .local v0, "numBands":I
    if-lez v0, :cond_22

    .line 162
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_14
    if-ge v1, v0, :cond_22

    .line 163
    iget-object v2, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mBands:Landroid/util/IntArray;

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/util/IntArray;->add(I)V

    .line 162
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 167
    .end local v1    # "i":I
    :cond_22
    new-instance v1, Landroid/util/IntArray;

    invoke-direct {v1}, Landroid/util/IntArray;-><init>()V

    iput-object v1, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mEarfcs:Landroid/util/IntArray;

    .line 168
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 169
    .local v1, "numEarfcs":I
    if-lez v1, :cond_3e

    .line 170
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_30
    if-ge v2, v1, :cond_3e

    .line 171
    iget-object v3, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mEarfcs:Landroid/util/IntArray;

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/util/IntArray;->add(I)V

    .line 170
    add-int/lit8 v2, v2, 0x1

    goto :goto_30

    .line 174
    .end local v2    # "i":I
    :cond_3e
    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 60
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 131
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 132
    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_36

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_36

    .line 133
    :cond_12
    move-object v2, p1

    check-cast v2, Landroid/telephony/satellite/SystemSelectionSpecifier;

    .line 134
    .local v2, "that":Landroid/telephony/satellite/SystemSelectionSpecifier;
    iget-object v3, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mMccMnc:Ljava/lang/String;

    iget-object v4, v2, Landroid/telephony/satellite/SystemSelectionSpecifier;->mMccMnc:Ljava/lang/String;

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_34

    iget-object v3, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mBands:Landroid/util/IntArray;

    iget-object v4, v2, Landroid/telephony/satellite/SystemSelectionSpecifier;->mBands:Landroid/util/IntArray;

    .line 135
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_34

    iget-object v3, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mEarfcs:Landroid/util/IntArray;

    iget-object v4, v2, Landroid/telephony/satellite/SystemSelectionSpecifier;->mEarfcs:Landroid/util/IntArray;

    .line 136
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_34

    goto :goto_35

    :cond_34
    move v0, v1

    .line 134
    :goto_35
    return v0

    .line 132
    .end local v2    # "that":Landroid/telephony/satellite/SystemSelectionSpecifier;
    :cond_36
    :goto_36
    return v1
.end method

.method public blacklist getBands()Landroid/util/IntArray;
    .registers 2

    .line 149
    iget-object v0, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mBands:Landroid/util/IntArray;

    return-object v0
.end method

.method public blacklist getEarfcs()Landroid/util/IntArray;
    .registers 2

    .line 153
    iget-object v0, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mEarfcs:Landroid/util/IntArray;

    return-object v0
.end method

.method public blacklist getMccMnc()Ljava/lang/String;
    .registers 2

    .line 145
    iget-object v0, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mMccMnc:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 4

    .line 141
    iget-object v0, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mMccMnc:Ljava/lang/String;

    iget-object v1, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mBands:Landroid/util/IntArray;

    iget-object v2, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mEarfcs:Landroid/util/IntArray;

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 5

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 103
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string/jumbo v1, "mccmnc:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 104
    iget-object v1, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mMccMnc:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    const-string v2, "bands:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    iget-object v2, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mBands:Landroid/util/IntArray;

    if-eqz v2, :cond_3f

    iget-object v2, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mBands:Landroid/util/IntArray;

    invoke-virtual {v2}, Landroid/util/IntArray;->size()I

    move-result v2

    if-lez v2, :cond_3f

    .line 109
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_27
    iget-object v3, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mBands:Landroid/util/IntArray;

    invoke-virtual {v3}, Landroid/util/IntArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_3e

    .line 110
    iget-object v3, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mBands:Landroid/util/IntArray;

    invoke-virtual {v3, v2}, Landroid/util/IntArray;->get(I)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 111
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    add-int/lit8 v2, v2, 0x1

    goto :goto_27

    .end local v2    # "i":I
    :cond_3e
    goto :goto_45

    .line 114
    :cond_3f
    const-string/jumbo v2, "none,"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    :goto_45
    const-string v2, "earfcs:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    iget-object v2, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mEarfcs:Landroid/util/IntArray;

    if-eqz v2, :cond_6f

    iget-object v2, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mEarfcs:Landroid/util/IntArray;

    invoke-virtual {v2}, Landroid/util/IntArray;->size()I

    move-result v2

    if-lez v2, :cond_6f

    .line 119
    const/4 v2, 0x0

    .restart local v2    # "i":I
    :goto_57
    iget-object v3, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mEarfcs:Landroid/util/IntArray;

    invoke-virtual {v3}, Landroid/util/IntArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_6e

    .line 120
    iget-object v3, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mEarfcs:Landroid/util/IntArray;

    invoke-virtual {v3, v2}, Landroid/util/IntArray;->get(I)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 121
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    add-int/lit8 v2, v2, 0x1

    goto :goto_57

    .end local v2    # "i":I
    :cond_6e
    goto :goto_75

    .line 124
    :cond_6f
    const-string/jumbo v1, "none"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    :goto_75
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 6
    .param p1, "out"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 65
    iget-object v0, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mMccMnc:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mMccMnc:Ljava/lang/String;

    .line 66
    iget-object v0, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mMccMnc:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString8(Ljava/lang/String;)V

    .line 68
    iget-object v0, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mBands:Landroid/util/IntArray;

    const/4 v1, 0x0

    if-eqz v0, :cond_39

    iget-object v0, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mBands:Landroid/util/IntArray;

    invoke-virtual {v0}, Landroid/util/IntArray;->size()I

    move-result v0

    if-lez v0, :cond_39

    .line 69
    iget-object v0, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mBands:Landroid/util/IntArray;

    invoke-virtual {v0}, Landroid/util/IntArray;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 70
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_24
    iget-object v2, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mBands:Landroid/util/IntArray;

    invoke-virtual {v2}, Landroid/util/IntArray;->size()I

    move-result v2

    if-ge v0, v2, :cond_38

    .line 71
    iget-object v2, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mBands:Landroid/util/IntArray;

    invoke-virtual {v2, v0}, Landroid/util/IntArray;->get(I)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 70
    add-int/lit8 v0, v0, 0x1

    goto :goto_24

    .end local v0    # "i":I
    :cond_38
    goto :goto_3c

    .line 74
    :cond_39
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 77
    :goto_3c
    iget-object v0, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mEarfcs:Landroid/util/IntArray;

    if-eqz v0, :cond_67

    iget-object v0, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mEarfcs:Landroid/util/IntArray;

    invoke-virtual {v0}, Landroid/util/IntArray;->size()I

    move-result v0

    if-lez v0, :cond_67

    .line 78
    iget-object v0, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mEarfcs:Landroid/util/IntArray;

    invoke-virtual {v0}, Landroid/util/IntArray;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 79
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_52
    iget-object v1, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mEarfcs:Landroid/util/IntArray;

    invoke-virtual {v1}, Landroid/util/IntArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_66

    .line 80
    iget-object v1, p0, Landroid/telephony/satellite/SystemSelectionSpecifier;->mEarfcs:Landroid/util/IntArray;

    invoke-virtual {v1, v0}, Landroid/util/IntArray;->get(I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 79
    add-int/lit8 v0, v0, 0x1

    goto :goto_52

    .end local v0    # "i":I
    :cond_66
    goto :goto_6a

    .line 83
    :cond_67
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 85
    :goto_6a
    return-void
.end method
