.class public final Lcom/android/server/art/VdexPath;
.super Ljava/lang/Object;
.source "VdexPath.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/android/server/art/VdexPath;",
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

    .line 57
    new-instance v0, Lcom/android/server/art/VdexPath$1;

    invoke-direct {v0}, Lcom/android/server/art/VdexPath$1;-><init>()V

    sput-object v0, Lcom/android/server/art/VdexPath;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(ILjava/lang/Object;)V
    .registers 3

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput p1, p0, Lcom/android/server/art/VdexPath;->_tag:I

    .line 34
    iput-object p2, p0, Lcom/android/server/art/VdexPath;->_value:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 2

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    invoke-virtual {p0, p1}, Lcom/android/server/art/VdexPath;->readFromParcel(Landroid/os/Parcel;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/android/server/art/VdexPath-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/VdexPath;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private _assertTag(I)V
    .registers 5

    .line 110
    invoke-virtual {p0}, Lcom/android/server/art/VdexPath;->getTag()I

    move-result v0

    if-ne v0, p1, :cond_7

    return-void

    .line 111
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bad access: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Lcom/android/server/art/VdexPath;->_tagString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/server/art/VdexPath;->getTag()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/server/art/VdexPath;->_tagString(I)Ljava/lang/String;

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

    .line 123
    iput p1, p0, Lcom/android/server/art/VdexPath;->_tag:I

    .line 124
    iput-object p2, p0, Lcom/android/server/art/VdexPath;->_value:Ljava/lang/Object;

    return-void
.end method

.method private _tagString(I)Ljava/lang/String;
    .registers 4

    if-nez p1, :cond_5

    .line 117
    const-string p0, "artifactsPath"

    return-object p0

    .line 119
    :cond_5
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
.end method

.method public static artifactsPath(Lcom/android/server/art/ArtifactsPath;)Lcom/android/server/art/VdexPath;
    .registers 3

    .line 45
    new-instance v0, Lcom/android/server/art/VdexPath;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Lcom/android/server/art/VdexPath;-><init>(ILjava/lang/Object;)V

    return-object v0
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 3

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return p0

    .line 103
    :cond_4
    instance-of v0, p1, Landroid/os/Parcelable;

    if-eqz v0, :cond_e

    .line 104
    check-cast p1, Landroid/os/Parcelable;

    invoke-interface {p1}, Landroid/os/Parcelable;->describeContents()I

    move-result p0

    :cond_e
    return p0
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    .line 94
    invoke-virtual {p0}, Lcom/android/server/art/VdexPath;->getTag()I

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 96
    :cond_8
    invoke-virtual {p0}, Lcom/android/server/art/VdexPath;->getArtifactsPath()Lcom/android/server/art/ArtifactsPath;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/art/VdexPath;->describeContents(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public getArtifactsPath()Lcom/android/server/art/ArtifactsPath;
    .registers 2

    const/4 v0, 0x0

    .line 49
    invoke-direct {p0, v0}, Lcom/android/server/art/VdexPath;->_assertTag(I)V

    .line 50
    iget-object p0, p0, Lcom/android/server/art/VdexPath;->_value:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/art/ArtifactsPath;

    return-object p0
.end method

.method public getTag()I
    .registers 1

    .line 38
    iget p0, p0, Lcom/android/server/art/VdexPath;->_tag:I

    return p0
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .registers 4

    .line 80
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-nez v0, :cond_12

    .line 84
    sget-object v1, Lcom/android/server/art/ArtifactsPath;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/art/ArtifactsPath;

    .line 85
    invoke-direct {p0, v0, p1}, Lcom/android/server/art/VdexPath;->_set(ILjava/lang/Object;)V

    return-void

    .line 88
    :cond_12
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
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 70
    iget v0, p0, Lcom/android/server/art/VdexPath;->_tag:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 71
    iget v0, p0, Lcom/android/server/art/VdexPath;->_tag:I

    if-eqz v0, :cond_a

    return-void

    .line 73
    :cond_a
    invoke-virtual {p0}, Lcom/android/server/art/VdexPath;->getArtifactsPath()Lcom/android/server/art/ArtifactsPath;

    move-result-object p0

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    return-void
.end method
