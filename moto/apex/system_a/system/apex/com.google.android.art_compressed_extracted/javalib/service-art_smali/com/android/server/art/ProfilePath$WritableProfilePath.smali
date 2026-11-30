.class public final Lcom/android/server/art/ProfilePath$WritableProfilePath;
.super Ljava/lang/Object;
.source "ProfilePath.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/ProfilePath;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WritableProfilePath"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/android/server/art/ProfilePath$WritableProfilePath;",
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

    .line 635
    new-instance v0, Lcom/android/server/art/ProfilePath$WritableProfilePath$1;

    invoke-direct {v0}, Lcom/android/server/art/ProfilePath$WritableProfilePath$1;-><init>()V

    sput-object v0, Lcom/android/server/art/ProfilePath$WritableProfilePath;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(ILjava/lang/Object;)V
    .registers 3

    .line 596
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 597
    iput p1, p0, Lcom/android/server/art/ProfilePath$WritableProfilePath;->_tag:I

    .line 598
    iput-object p2, p0, Lcom/android/server/art/ProfilePath$WritableProfilePath;->_value:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 2

    .line 592
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 593
    invoke-virtual {p0, p1}, Lcom/android/server/art/ProfilePath$WritableProfilePath;->readFromParcel(Landroid/os/Parcel;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/android/server/art/ProfilePath-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/art/ProfilePath$WritableProfilePath;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private _assertTag(I)V
    .registers 5

    .line 699
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath$WritableProfilePath;->getTag()I

    move-result v0

    if-ne v0, p1, :cond_7

    return-void

    .line 700
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bad access: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Lcom/android/server/art/ProfilePath$WritableProfilePath;->_tagString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath$WritableProfilePath;->getTag()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/server/art/ProfilePath$WritableProfilePath;->_tagString(I)Ljava/lang/String;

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

    .line 713
    iput p1, p0, Lcom/android/server/art/ProfilePath$WritableProfilePath;->_tag:I

    .line 714
    iput-object p2, p0, Lcom/android/server/art/ProfilePath$WritableProfilePath;->_value:Ljava/lang/Object;

    return-void
.end method

.method private _tagString(I)Ljava/lang/String;
    .registers 4

    if-eqz p1, :cond_1f

    const/4 p0, 0x1

    if-ne p1, p0, :cond_8

    .line 707
    const-string p0, "forSecondary"

    return-object p0

    .line 709
    :cond_8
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

    .line 706
    :cond_1f
    const-string p0, "forPrimary"

    return-object p0
.end method

.method private describeContents(Ljava/lang/Object;)I
    .registers 3

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return p0

    .line 692
    :cond_4
    instance-of v0, p1, Landroid/os/Parcelable;

    if-eqz v0, :cond_e

    .line 693
    check-cast p1, Landroid/os/Parcelable;

    invoke-interface {p1}, Landroid/os/Parcelable;->describeContents()I

    move-result p0

    :cond_e
    return p0
.end method

.method public static forPrimary(Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;)Lcom/android/server/art/ProfilePath$WritableProfilePath;
    .registers 3

    .line 608
    new-instance v0, Lcom/android/server/art/ProfilePath$WritableProfilePath;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Lcom/android/server/art/ProfilePath$WritableProfilePath;-><init>(ILjava/lang/Object;)V

    return-object v0
.end method

.method public static forSecondary(Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;)Lcom/android/server/art/ProfilePath$WritableProfilePath;
    .registers 3

    .line 623
    new-instance v0, Lcom/android/server/art/ProfilePath$WritableProfilePath;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0}, Lcom/android/server/art/ProfilePath$WritableProfilePath;-><init>(ILjava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public describeContents()I
    .registers 3

    .line 680
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath$WritableProfilePath;->getTag()I

    move-result v0

    if-eqz v0, :cond_14

    const/4 v1, 0x1

    if-eq v0, v1, :cond_b

    const/4 p0, 0x0

    return p0

    .line 685
    :cond_b
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath$WritableProfilePath;->getForSecondary()Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/art/ProfilePath$WritableProfilePath;->describeContents(Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 682
    :cond_14
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath$WritableProfilePath;->getForPrimary()Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/art/ProfilePath$WritableProfilePath;->describeContents(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public getForPrimary()Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;
    .registers 2

    const/4 v0, 0x0

    .line 612
    invoke-direct {p0, v0}, Lcom/android/server/art/ProfilePath$WritableProfilePath;->_assertTag(I)V

    .line 613
    iget-object p0, p0, Lcom/android/server/art/ProfilePath$WritableProfilePath;->_value:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;

    return-object p0
.end method

.method public getForSecondary()Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;
    .registers 2

    const/4 v0, 0x1

    .line 627
    invoke-direct {p0, v0}, Lcom/android/server/art/ProfilePath$WritableProfilePath;->_assertTag(I)V

    .line 628
    iget-object p0, p0, Lcom/android/server/art/ProfilePath$WritableProfilePath;->_value:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;

    return-object p0
.end method

.method public getTag()I
    .registers 1

    .line 602
    iget p0, p0, Lcom/android/server/art/ProfilePath$WritableProfilePath;->_tag:I

    return p0
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .registers 4

    .line 661
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_2c

    const/4 v1, 0x1

    if-ne v0, v1, :cond_15

    .line 670
    sget-object v1, Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;

    .line 671
    invoke-direct {p0, v0, p1}, Lcom/android/server/art/ProfilePath$WritableProfilePath;->_set(ILjava/lang/Object;)V

    return-void

    .line 674
    :cond_15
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

    .line 665
    :cond_2c
    sget-object v1, Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;

    .line 666
    invoke-direct {p0, v0, p1}, Lcom/android/server/art/ProfilePath$WritableProfilePath;->_set(ILjava/lang/Object;)V

    return-void
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 648
    iget v0, p0, Lcom/android/server/art/ProfilePath$WritableProfilePath;->_tag:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 649
    iget v0, p0, Lcom/android/server/art/ProfilePath$WritableProfilePath;->_tag:I

    if-eqz v0, :cond_15

    const/4 v1, 0x1

    if-eq v0, v1, :cond_d

    return-void

    .line 654
    :cond_d
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath$WritableProfilePath;->getForSecondary()Lcom/android/server/art/ProfilePath$SecondaryRefProfilePath;

    move-result-object p0

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    return-void

    .line 651
    :cond_15
    invoke-virtual {p0}, Lcom/android/server/art/ProfilePath$WritableProfilePath;->getForPrimary()Lcom/android/server/art/ProfilePath$PrimaryRefProfilePath;

    move-result-object p0

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    return-void
.end method
