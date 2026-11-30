.class public final Landroid/ranging/oob/OobHandle;
.super Ljava/lang/Object;
.source "OobHandle.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mRangingDevice:Landroid/ranging/RangingDevice;

.field private final mSessionHandle:Landroid/ranging/SessionHandle;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 32
    new-instance v0, Landroid/ranging/oob/OobHandle$1;

    invoke-direct {v0}, Landroid/ranging/oob/OobHandle$1;-><init>()V

    sput-object v0, Landroid/ranging/oob/OobHandle;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .registers 4

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    const-class v0, Landroid/ranging/SessionHandle;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/SessionHandle;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/ranging/SessionHandle;

    iput-object v0, p0, Landroid/ranging/oob/OobHandle;->mSessionHandle:Landroid/ranging/SessionHandle;

    .line 54
    const-class v0, Landroid/ranging/RangingDevice;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/RangingDevice;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/ranging/RangingDevice;

    iput-object p1, p0, Landroid/ranging/oob/OobHandle;->mRangingDevice:Landroid/ranging/RangingDevice;

    return-void
.end method

.method public constructor <init>(Landroid/ranging/SessionHandle;Landroid/ranging/RangingDevice;)V
    .registers 3

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Landroid/ranging/oob/OobHandle;->mSessionHandle:Landroid/ranging/SessionHandle;

    .line 48
    iput-object p2, p0, Landroid/ranging/oob/OobHandle;->mRangingDevice:Landroid/ranging/RangingDevice;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 80
    :cond_4
    instance-of v1, p1, Landroid/ranging/oob/OobHandle;

    const/4 v2, 0x0

    if-eqz v1, :cond_28

    check-cast p1, Landroid/ranging/oob/OobHandle;

    .line 81
    invoke-virtual {p0}, Landroid/ranging/oob/OobHandle;->getSessionHandle()Landroid/ranging/SessionHandle;

    move-result-object v1

    invoke-virtual {p1}, Landroid/ranging/oob/OobHandle;->getSessionHandle()Landroid/ranging/SessionHandle;

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_28

    .line 82
    invoke-virtual {p0}, Landroid/ranging/oob/OobHandle;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object p0

    invoke-virtual {p1}, Landroid/ranging/oob/OobHandle;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_28

    return v0

    :cond_28
    return v2
.end method

.method public getRangingDevice()Landroid/ranging/RangingDevice;
    .registers 1

    .line 74
    iget-object p0, p0, Landroid/ranging/oob/OobHandle;->mRangingDevice:Landroid/ranging/RangingDevice;

    return-object p0
.end method

.method public getSessionHandle()Landroid/ranging/SessionHandle;
    .registers 1

    .line 70
    iget-object p0, p0, Landroid/ranging/oob/OobHandle;->mSessionHandle:Landroid/ranging/SessionHandle;

    return-object p0
.end method

.method public hashCode()I
    .registers 2

    .line 87
    invoke-virtual {p0}, Landroid/ranging/oob/OobHandle;->getSessionHandle()Landroid/ranging/SessionHandle;

    move-result-object v0

    invoke-virtual {p0}, Landroid/ranging/oob/OobHandle;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OobHandle{ mSessionHandle="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/ranging/oob/OobHandle;->mSessionHandle:Landroid/ranging/SessionHandle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mRangingDevice="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/ranging/oob/OobHandle;->mRangingDevice:Landroid/ranging/RangingDevice;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 60
    iget-object v0, p0, Landroid/ranging/oob/OobHandle;->mSessionHandle:Landroid/ranging/SessionHandle;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 61
    iget-object p0, p0, Landroid/ranging/oob/OobHandle;->mRangingDevice:Landroid/ranging/RangingDevice;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    return-void
.end method
