.class public final Lcom/android/server/art/ProfilePath;
.super Ljava/lang/Object;
.source "ProfilePath.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;,
        Lcom/android/server/art/ProfilePath$PrebuiltProfilePath;,
        Lcom/android/server/art/ProfilePath$PrimaryCurProfilePath;,
        Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;,
        Lcom/android/server/art/ProfilePath$SecondaryCurProfilePath;,
        Lcom/android/server/art/ProfilePath$TmpProfilePath;,
        Lcom/android/server/art/ProfilePath$WritableProfilePath;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/android/server/art/ProfilePath;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private _tag:I

.field private _value:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 153
    new-instance v0, Lcom/android/server/art/ProfilePath$1;

    invoke-direct {v0}, Lcom/android/server/art/ProfilePath$1;-><init>()V

    sput-object v0, Lcom/android/server/art/ProfilePath;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(ILjava/lang/Object;)V
    .registers 3

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput p1, p0, Lcom/android/server/art/ProfilePath;->_tag:I

    .line 40
    iput-object p2, p0, Lcom/android/server/art/ProfilePath;->_value:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 2

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    invoke-virtual {p0, p1}, Lcom/android/server/art/ProfilePath;->readFromParcel(Landroid/os/Parcel;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/android/server/art/ProfilePath-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/ProfilePath;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private _assertTag(I)V
    .registers 5

    .line 272
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getTag()I

    move-result v0

    if-ne v0, p1, :cond_7

    return-void

    .line 273
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bad access: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Lcom/android/server/art/ProfilePath;->_tagString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getTag()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/server/art/ProfilePath;->_tagString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " is available."

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private _set(ILjava/lang/Object;)V
    .registers 3

    .line 291
    iput p1, p0, Lcom/android/server/art/ProfilePath;->_tag:I

    .line 292
    iput-object p2, p0, Lcom/android/server/art/ProfilePath;->_value:Ljava/lang/Object;

    return-void
.end method

.method private _tagString(I)Ljava/lang/String;
    .registers 4

    packed-switch p1, :pswitch_data_30

    .line 287
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unknown field: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 285
    :pswitch_1a
    const-string p0, "dexMetadataPath"

    return-object p0

    .line 284
    :pswitch_1d
    const-string p0, "tmpProfilePath"

    return-object p0

    .line 283
    :pswitch_20
    const-string p0, "secondaryCurProfilePath"

    return-object p0

    .line 282
    :pswitch_23
    const-string p0, "secondaryRefProfilePath"

    return-object p0

    .line 281
    :pswitch_26
    const-string p0, "primaryCurProfilePath"

    return-object p0

    .line 280
    :pswitch_29
    const-string p0, "prebuiltProfilePath"

    return-object p0

    .line 279
    :pswitch_2c
    const-string p0, "primaryRefProfilePath"

    return-object p0

    nop

    :pswitch_data_30
    .packed-switch 0x0
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
    .end packed-switch
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 3

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return p0

    .line 265
    :cond_4
    instance-of v0, p1, Landroid/os/Parcelable;

    if-eqz v0, :cond_e

    .line 266
    check-cast p1, Landroid/os/Parcelable;

    invoke-interface {p1}, Landroid/os/Parcelable;->describeContents()I

    move-result p0

    :cond_e
    return p0
.end method

.method public static dexMetadataPath(Lcom/android/server/art/DexMetadataPath;)Lcom/android/server/art/ProfilePath;
    .registers 3

    .line 141
    new-instance v0, Lcom/android/server/art/ProfilePath;

    const/4 v1, 0x6

    invoke-direct {v0, v1, p0}, Lcom/android/server/art/ProfilePath;-><init>(ILjava/lang/Object;)V

    return-object v0
.end method

.method public static prebuiltProfilePath(Lcom/android/server/art/ProfilePath$PrebuiltProfilePath;)Lcom/android/server/art/ProfilePath;
    .registers 3

    .line 65
    new-instance v0, Lcom/android/server/art/ProfilePath;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0}, Lcom/android/server/art/ProfilePath;-><init>(ILjava/lang/Object;)V

    return-object v0
.end method

.method public static primaryCurProfilePath(Lcom/android/server/art/ProfilePath$PrimaryCurProfilePath;)Lcom/android/server/art/ProfilePath;
    .registers 3

    .line 80
    new-instance v0, Lcom/android/server/art/ProfilePath;

    const/4 v1, 0x2

    invoke-direct {v0, v1, p0}, Lcom/android/server/art/ProfilePath;-><init>(ILjava/lang/Object;)V

    return-object v0
.end method

.method public static primaryRefProfilePath(Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;)Lcom/android/server/art/ProfilePath;
    .registers 3

    .line 50
    new-instance v0, Lcom/android/server/art/ProfilePath;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Lcom/android/server/art/ProfilePath;-><init>(ILjava/lang/Object;)V

    return-object v0
.end method

.method public static secondaryCurProfilePath(Lcom/android/server/art/ProfilePath$SecondaryCurProfilePath;)Lcom/android/server/art/ProfilePath;
    .registers 3

    .line 110
    new-instance v0, Lcom/android/server/art/ProfilePath;

    const/4 v1, 0x4

    invoke-direct {v0, v1, p0}, Lcom/android/server/art/ProfilePath;-><init>(ILjava/lang/Object;)V

    return-object v0
.end method

.method public static secondaryRefProfilePath(Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;)Lcom/android/server/art/ProfilePath;
    .registers 3

    .line 95
    new-instance v0, Lcom/android/server/art/ProfilePath;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p0}, Lcom/android/server/art/ProfilePath;-><init>(ILjava/lang/Object;)V

    return-object v0
.end method

.method public static tmpProfilePath(Lcom/android/server/art/ProfilePath$TmpProfilePath;)Lcom/android/server/art/ProfilePath;
    .registers 3

    .line 125
    new-instance v0, Lcom/android/server/art/ProfilePath;

    const/4 v1, 0x5

    invoke-direct {v0, v1, p0}, Lcom/android/server/art/ProfilePath;-><init>(ILjava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    .line 238
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getTag()I

    move-result v0

    packed-switch v0, :pswitch_data_48

    const/4 p0, 0x0

    return p0

    .line 258
    :pswitch_9
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getDexMetadataPath()Lcom/android/server/art/DexMetadataPath;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/art/ProfilePath;->describeContents(Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 255
    :pswitch_12
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getTmpProfilePath()Lcom/android/server/art/ProfilePath$TmpProfilePath;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/art/ProfilePath;->describeContents(Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 252
    :pswitch_1b
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getSecondaryCurProfilePath()Lcom/android/server/art/ProfilePath$SecondaryCurProfilePath;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/art/ProfilePath;->describeContents(Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 249
    :pswitch_24
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getSecondaryRefProfilePath()Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/art/ProfilePath;->describeContents(Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 246
    :pswitch_2d
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getPrimaryCurProfilePath()Lcom/android/server/art/ProfilePath$PrimaryCurProfilePath;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/art/ProfilePath;->describeContents(Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 243
    :pswitch_36
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getPrebuiltProfilePath()Lcom/android/server/art/ProfilePath$PrebuiltProfilePath;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/art/ProfilePath;->describeContents(Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 240
    :pswitch_3f
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getPrimaryRefProfilePath()Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/art/ProfilePath;->describeContents(Ljava/lang/Object;)I

    move-result p0

    return p0

    :pswitch_data_48
    .packed-switch 0x0
        :pswitch_3f
        :pswitch_36
        :pswitch_2d
        :pswitch_24
        :pswitch_1b
        :pswitch_12
        :pswitch_9
    .end packed-switch
.end method

.method public getDexMetadataPath()Lcom/android/server/art/DexMetadataPath;
    .registers 2

    const/4 v0, 0x6

    .line 145
    invoke-direct {p0, v0}, Lcom/android/server/art/ProfilePath;->_assertTag(I)V

    .line 146
    iget-object p0, p0, Lcom/android/server/art/ProfilePath;->_value:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/art/DexMetadataPath;

    return-object p0
.end method

.method public getPrebuiltProfilePath()Lcom/android/server/art/ProfilePath$PrebuiltProfilePath;
    .registers 2

    const/4 v0, 0x1

    .line 69
    invoke-direct {p0, v0}, Lcom/android/server/art/ProfilePath;->_assertTag(I)V

    .line 70
    iget-object p0, p0, Lcom/android/server/art/ProfilePath;->_value:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/art/ProfilePath$PrebuiltProfilePath;

    return-object p0
.end method

.method public getPrimaryCurProfilePath()Lcom/android/server/art/ProfilePath$PrimaryCurProfilePath;
    .registers 2

    const/4 v0, 0x2

    .line 84
    invoke-direct {p0, v0}, Lcom/android/server/art/ProfilePath;->_assertTag(I)V

    .line 85
    iget-object p0, p0, Lcom/android/server/art/ProfilePath;->_value:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/art/ProfilePath$PrimaryCurProfilePath;

    return-object p0
.end method

.method public getPrimaryRefProfilePath()Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;
    .registers 2

    const/4 v0, 0x0

    .line 54
    invoke-direct {p0, v0}, Lcom/android/server/art/ProfilePath;->_assertTag(I)V

    .line 55
    iget-object p0, p0, Lcom/android/server/art/ProfilePath;->_value:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;

    return-object p0
.end method

.method public getSecondaryCurProfilePath()Lcom/android/server/art/ProfilePath$SecondaryCurProfilePath;
    .registers 2

    const/4 v0, 0x4

    .line 114
    invoke-direct {p0, v0}, Lcom/android/server/art/ProfilePath;->_assertTag(I)V

    .line 115
    iget-object p0, p0, Lcom/android/server/art/ProfilePath;->_value:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/art/ProfilePath$SecondaryCurProfilePath;

    return-object p0
.end method

.method public getSecondaryRefProfilePath()Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;
    .registers 2

    const/4 v0, 0x3

    .line 99
    invoke-direct {p0, v0}, Lcom/android/server/art/ProfilePath;->_assertTag(I)V

    .line 100
    iget-object p0, p0, Lcom/android/server/art/ProfilePath;->_value:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;

    return-object p0
.end method

.method public getTag()I
    .registers 1

    .line 44
    iget p0, p0, Lcom/android/server/art/ProfilePath;->_tag:I

    return p0
.end method

.method public getTmpProfilePath()Lcom/android/server/art/ProfilePath$TmpProfilePath;
    .registers 2

    const/4 v0, 0x5

    .line 129
    invoke-direct {p0, v0}, Lcom/android/server/art/ProfilePath;->_assertTag(I)V

    .line 130
    iget-object p0, p0, Lcom/android/server/art/ProfilePath;->_value:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/art/ProfilePath$TmpProfilePath;

    return-object p0
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .registers 4

    .line 194
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    packed-switch v0, :pswitch_data_72

    .line 232
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "union: unknown tag: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 228
    :pswitch_1e
    sget-object v1, Lcom/android/server/art/DexMetadataPath;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/art/DexMetadataPath;

    .line 229
    invoke-direct {p0, v0, p1}, Lcom/android/server/art/ProfilePath;->_set(ILjava/lang/Object;)V

    return-void

    .line 223
    :pswitch_2a
    sget-object v1, Lcom/android/server/art/ProfilePath$TmpProfilePath;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/art/ProfilePath$TmpProfilePath;

    .line 224
    invoke-direct {p0, v0, p1}, Lcom/android/server/art/ProfilePath;->_set(ILjava/lang/Object;)V

    return-void

    .line 218
    :pswitch_36
    sget-object v1, Lcom/android/server/art/ProfilePath$SecondaryCurProfilePath;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/art/ProfilePath$SecondaryCurProfilePath;

    .line 219
    invoke-direct {p0, v0, p1}, Lcom/android/server/art/ProfilePath;->_set(ILjava/lang/Object;)V

    return-void

    .line 213
    :pswitch_42
    sget-object v1, Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;

    .line 214
    invoke-direct {p0, v0, p1}, Lcom/android/server/art/ProfilePath;->_set(ILjava/lang/Object;)V

    return-void

    .line 208
    :pswitch_4e
    sget-object v1, Lcom/android/server/art/ProfilePath$PrimaryCurProfilePath;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/art/ProfilePath$PrimaryCurProfilePath;

    .line 209
    invoke-direct {p0, v0, p1}, Lcom/android/server/art/ProfilePath;->_set(ILjava/lang/Object;)V

    return-void

    .line 203
    :pswitch_5a
    sget-object v1, Lcom/android/server/art/ProfilePath$PrebuiltProfilePath;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/art/ProfilePath$PrebuiltProfilePath;

    .line 204
    invoke-direct {p0, v0, p1}, Lcom/android/server/art/ProfilePath;->_set(ILjava/lang/Object;)V

    return-void

    .line 198
    :pswitch_66
    sget-object v1, Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;

    .line 199
    invoke-direct {p0, v0, p1}, Lcom/android/server/art/ProfilePath;->_set(ILjava/lang/Object;)V

    return-void

    :pswitch_data_72
    .packed-switch 0x0
        :pswitch_66
        :pswitch_5a
        :pswitch_4e
        :pswitch_42
        :pswitch_36
        :pswitch_2a
        :pswitch_1e
    .end packed-switch
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 166
    iget v0, p0, Lcom/android/server/art/ProfilePath;->_tag:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 167
    iget v0, p0, Lcom/android/server/art/ProfilePath;->_tag:I

    packed-switch v0, :pswitch_data_44

    return-void

    .line 187
    :pswitch_b
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getDexMetadataPath()Lcom/android/server/art/DexMetadataPath;

    move-result-object p0

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    return-void

    .line 184
    :pswitch_13
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getTmpProfilePath()Lcom/android/server/art/ProfilePath$TmpProfilePath;

    move-result-object p0

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    return-void

    .line 181
    :pswitch_1b
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getSecondaryCurProfilePath()Lcom/android/server/art/ProfilePath$SecondaryCurProfilePath;

    move-result-object p0

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    return-void

    .line 178
    :pswitch_23
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getSecondaryRefProfilePath()Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;

    move-result-object p0

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    return-void

    .line 175
    :pswitch_2b
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getPrimaryCurProfilePath()Lcom/android/server/art/ProfilePath$PrimaryCurProfilePath;

    move-result-object p0

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    return-void

    .line 172
    :pswitch_33
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getPrebuiltProfilePath()Lcom/android/server/art/ProfilePath$PrebuiltProfilePath;

    move-result-object p0

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    return-void

    .line 169
    :pswitch_3b
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath;->getPrimaryRefProfilePath()Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;

    move-result-object p0

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    return-void

    nop

    :pswitch_data_44
    .packed-switch 0x0
        :pswitch_3b
        :pswitch_33
        :pswitch_2b
        :pswitch_23
        :pswitch_1b
        :pswitch_13
        :pswitch_b
    .end packed-switch
.end method
