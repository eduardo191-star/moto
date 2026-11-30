.class public final Landroid/ranging/uwb/UwbComplexChannel;
.super Ljava/lang/Object;
.source "UwbComplexChannel.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;

.field private static final PREAMBLE_INDEXES_BPRF:[I


# instance fields
.field private final mChannel:I

.field private final mPreambleIndex:I


# direct methods
.method static bridge synthetic -$$Nest$sfgetPREAMBLE_INDEXES_BPRF()[I
    .registers 1

    .line 0
    sget-object v0, Landroid/ranging/uwb/UwbComplexChannel;->PREAMBLE_INDEXES_BPRF:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    const/16 v0, 0xb

    const/16 v1, 0xc

    const/16 v2, 0x9

    const/16 v3, 0xa

    .line 137
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Landroid/ranging/uwb/UwbComplexChannel;->PREAMBLE_INDEXES_BPRF:[I

    .line 158
    new-instance v0, Landroid/ranging/uwb/UwbComplexChannel$1;

    invoke-direct {v0}, Landroid/ranging/uwb/UwbComplexChannel$1;-><init>()V

    sput-object v0, Landroid/ranging/uwb/UwbComplexChannel;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 3

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 153
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/uwb/UwbComplexChannel;->mChannel:I

    .line 154
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Landroid/ranging/uwb/UwbComplexChannel;->mPreambleIndex:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/uwb/UwbComplexChannel-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/uwb/UwbComplexChannel;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor <init>(Landroid/ranging/uwb/UwbComplexChannel$Builder;)V
    .registers 3

    .line 147
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 148
    invoke-static {p1}, Landroid/ranging/uwb/UwbComplexChannel$Builder;->-$$Nest$fgetmChannel(Landroid/ranging/uwb/UwbComplexChannel$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/uwb/UwbComplexChannel;->mChannel:I

    .line 149
    invoke-static {p1}, Landroid/ranging/uwb/UwbComplexChannel$Builder;->-$$Nest$fgetmPreambleIndex(Landroid/ranging/uwb/UwbComplexChannel$Builder;)I

    move-result p1

    iput p1, p0, Landroid/ranging/uwb/UwbComplexChannel;->mPreambleIndex:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/ranging/uwb/UwbComplexChannel$Builder;Landroid/ranging/uwb/UwbComplexChannel-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/uwb/UwbComplexChannel;-><init>(Landroid/ranging/uwb/UwbComplexChannel$Builder;)V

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

    .line 207
    :cond_4
    instance-of v1, p1, Landroid/ranging/uwb/UwbComplexChannel;

    const/4 v2, 0x0

    if-eqz v1, :cond_18

    check-cast p1, Landroid/ranging/uwb/UwbComplexChannel;

    .line 208
    iget v1, p0, Landroid/ranging/uwb/UwbComplexChannel;->mChannel:I

    iget v3, p1, Landroid/ranging/uwb/UwbComplexChannel;->mChannel:I

    if-ne v1, v3, :cond_18

    iget p0, p0, Landroid/ranging/uwb/UwbComplexChannel;->mPreambleIndex:I

    iget p1, p1, Landroid/ranging/uwb/UwbComplexChannel;->mPreambleIndex:I

    if-ne p0, p1, :cond_18

    return v0

    :cond_18
    return v2
.end method

.method public getChannel()I
    .registers 1

    .line 177
    iget p0, p0, Landroid/ranging/uwb/UwbComplexChannel;->mChannel:I

    return p0
.end method

.method public getPreambleIndex()I
    .registers 1

    .line 190
    iget p0, p0, Landroid/ranging/uwb/UwbComplexChannel;->mPreambleIndex:I

    return p0
.end method

.method public hashCode()I
    .registers 2

    .line 213
    iget v0, p0, Landroid/ranging/uwb/UwbComplexChannel;->mChannel:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Landroid/ranging/uwb/UwbComplexChannel;->mPreambleIndex:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 272
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UwbComplexChannel{ mChannel="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/ranging/uwb/UwbComplexChannel;->mChannel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mPreambleIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/ranging/uwb/UwbComplexChannel;->mPreambleIndex:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 200
    iget p2, p0, Landroid/ranging/uwb/UwbComplexChannel;->mChannel:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 201
    iget p0, p0, Landroid/ranging/uwb/UwbComplexChannel;->mPreambleIndex:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
