.class Landroid/app/appsearch/aidl/AppSearchBatchResultParcel$1;
.super Landroid/app/appsearch/aidl/AppSearchBatchResultParcelCreator;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/app/appsearch/aidl/AppSearchBatchResultParcel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Landroid/app/appsearch/aidl/AppSearchBatchResultParcelCreator;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Landroid/app/appsearch/aidl/AppSearchBatchResultParcel;
    .registers 5

    .line 1
    invoke-static {p1}, Landroid/app/appsearch/ParcelableUtil;->readBlob(Landroid/os/Parcel;)[B

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    check-cast p0, [B

    .line 9
    .line 10
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    :try_start_d
    array-length v0, p0

    .line 15
    const/4 v1, 0x0

    .line 16
    invoke-virtual {p1, p0, v1, v0}, Landroid/os/Parcel;->unmarshall([BII)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p1}, Landroid/os/Parcel;->dataSize()I

    .line 23
    .line 24
    .line 25
    move-result p0

    .line 26
    new-instance v0, Landroid/os/Bundle;

    .line 27
    .line 28
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 29
    .line 30
    .line 31
    :goto_1e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 32
    .line 33
    .line 34
    move-result v1

    .line 35
    if-ge v1, p0, :cond_35

    .line 36
    .line 37
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    invoke-static {p1}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->directlyReadFromParcel(Landroid/os/Parcel;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 45
    .line 46
    .line 47
    move-result-object v2

    .line 48
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 49
    .line 50
    .line 51
    goto :goto_1e

    .line 52
    :catchall_33
    move-exception p0

    .line 53
    goto :goto_3e

    .line 54
    :cond_35
    new-instance p0, Landroid/app/appsearch/aidl/AppSearchBatchResultParcel;

    .line 55
    .line 56
    invoke-direct {p0, v0}, Landroid/app/appsearch/aidl/AppSearchBatchResultParcel;-><init>(Landroid/os/Bundle;)V
    :try_end_3a
    .catchall {:try_start_d .. :try_end_3a} :catchall_33

    .line 57
    .line 58
    .line 59
    invoke-virtual {p1}, Landroid/os/Parcel;->recycle()V

    .line 60
    .line 61
    .line 62
    return-object p0

    .line 63
    :goto_3e
    invoke-virtual {p1}, Landroid/os/Parcel;->recycle()V

    .line 64
    .line 65
    .line 66
    throw p0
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

    .line 67
    invoke-virtual {p0, p1}, Landroid/app/appsearch/aidl/AppSearchBatchResultParcel$1;->createFromParcel(Landroid/os/Parcel;)Landroid/app/appsearch/aidl/AppSearchBatchResultParcel;

    move-result-object p0

    return-object p0
.end method
