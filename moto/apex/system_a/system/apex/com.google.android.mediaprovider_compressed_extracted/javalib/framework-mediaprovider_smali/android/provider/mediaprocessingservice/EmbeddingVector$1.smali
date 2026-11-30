.class Landroid/provider/mediaprocessingservice/EmbeddingVector$1;
.super Ljava/lang/Object;
.source "EmbeddingVector.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/provider/mediaprocessingservice/EmbeddingVector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroid/provider/mediaprocessingservice/EmbeddingVector;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Landroid/provider/mediaprocessingservice/EmbeddingVector;
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 93
    new-instance v0, Landroid/provider/mediaprocessingservice/EmbeddingVector;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Landroid/provider/mediaprocessingservice/EmbeddingVector;-><init>(Landroid/os/Parcel;Landroid/provider/mediaprocessingservice/EmbeddingVector-IA;)V

    return-object v0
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

    .line 90
    invoke-virtual {p0, p1}, Landroid/provider/mediaprocessingservice/EmbeddingVector$1;->createFromParcel(Landroid/os/Parcel;)Landroid/provider/mediaprocessingservice/EmbeddingVector;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newArray(I)[Landroid/provider/mediaprocessingservice/EmbeddingVector;
    .registers 3
    .param p1, "size"    # I

    .line 98
    new-array v0, p1, [Landroid/provider/mediaprocessingservice/EmbeddingVector;

    return-object v0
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

    .line 90
    invoke-virtual {p0, p1}, Landroid/provider/mediaprocessingservice/EmbeddingVector$1;->newArray(I)[Landroid/provider/mediaprocessingservice/EmbeddingVector;

    move-result-object p1

    return-object p1
.end method
