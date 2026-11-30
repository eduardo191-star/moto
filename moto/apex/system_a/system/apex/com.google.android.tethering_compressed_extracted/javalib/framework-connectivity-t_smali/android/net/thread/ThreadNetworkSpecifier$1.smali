.class Landroid/net/thread/ThreadNetworkSpecifier$1;
.super Ljava/lang/Object;
.source "ThreadNetworkSpecifier.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/thread/ThreadNetworkSpecifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroid/net/thread/ThreadNetworkSpecifier;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 188
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Landroid/net/thread/ThreadNetworkSpecifier;
    .registers 5
    .param p1, "in"    # Landroid/os/Parcel;

    .line 191
    const-class v0, Landroid/net/thread/ActiveOperationalDataset;

    .line 193
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/net/thread/ActiveOperationalDataset;

    .line 192
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/thread/ActiveOperationalDataset;

    .line 195
    .local v0, "activeDataset":Landroid/net/thread/ActiveOperationalDataset;
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 196
    .local v1, "createPartitionIfNotFound":Z
    new-instance v2, Landroid/net/thread/ThreadNetworkSpecifier$Builder;

    invoke-direct {v2}, Landroid/net/thread/ThreadNetworkSpecifier$Builder;-><init>()V

    .line 197
    invoke-virtual {v2, v0}, Landroid/net/thread/ThreadNetworkSpecifier$Builder;->setActiveOperationalDataset(Landroid/net/thread/ActiveOperationalDataset;)Landroid/net/thread/ThreadNetworkSpecifier$Builder;

    move-result-object v2

    .line 198
    invoke-virtual {v2, v1}, Landroid/net/thread/ThreadNetworkSpecifier$Builder;->setShouldCreatePartitionIfNotFound(Z)Landroid/net/thread/ThreadNetworkSpecifier$Builder;

    move-result-object v2

    .line 199
    invoke-virtual {v2}, Landroid/net/thread/ThreadNetworkSpecifier$Builder;->build()Landroid/net/thread/ThreadNetworkSpecifier;

    move-result-object v2

    .line 196
    return-object v2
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

    .line 188
    invoke-virtual {p0, p1}, Landroid/net/thread/ThreadNetworkSpecifier$1;->createFromParcel(Landroid/os/Parcel;)Landroid/net/thread/ThreadNetworkSpecifier;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newArray(I)[Landroid/net/thread/ThreadNetworkSpecifier;
    .registers 3
    .param p1, "size"    # I

    .line 204
    new-array v0, p1, [Landroid/net/thread/ThreadNetworkSpecifier;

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

    .line 188
    invoke-virtual {p0, p1}, Landroid/net/thread/ThreadNetworkSpecifier$1;->newArray(I)[Landroid/net/thread/ThreadNetworkSpecifier;

    move-result-object p1

    return-object p1
.end method
