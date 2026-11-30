.class Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize$1;
.super Ljava/lang/Object;
.source "GridSize.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;
    .registers 2

    .line 31
    new-instance p0, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;

    invoke-direct {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;-><init>(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic whitelist createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 28
    invoke-virtual {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize$1;->createFromParcel(Landroid/os/Parcel;)Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;

    move-result-object p0

    return-object p0
.end method

.method public blacklist newArray(I)[Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;
    .registers 2

    .line 36
    new-array p0, p1, [Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;

    return-object p0
.end method

.method public bridge synthetic whitelist newArray(I)[Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 28
    invoke-virtual {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize$1;->newArray(I)[Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;

    move-result-object p0

    return-object p0
.end method
