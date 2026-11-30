.class public Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;
.super Ljava/lang/Object;
.source "GridSize.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mColumns:I

.field private final blacklist mRows:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 28
    new-instance v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize$1;

    invoke-direct {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize$1;-><init>()V

    sput-object v0, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor whitelist <init>(II)V
    .registers 4

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 19
    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;->mRows:I

    .line 20
    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;->mColumns:I

    return-void
.end method

.method protected constructor whitelist <init>(Landroid/os/Parcel;)V
    .registers 3

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;->mRows:I

    .line 25
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;->mColumns:I

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public whitelist getColumns()I
    .registers 1

    .line 53
    iget p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;->mColumns:I

    return p0
.end method

.method public whitelist getRows()I
    .registers 1

    .line 45
    iget p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;->mRows:I

    return p0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 63
    iget p2, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;->mRows:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 64
    iget p0, p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;->mColumns:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
