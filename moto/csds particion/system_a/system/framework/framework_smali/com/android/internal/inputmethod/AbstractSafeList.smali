.class public abstract Lcom/android/internal/inputmethod/AbstractSafeList;
.super Ljava/lang/Object;
.source "AbstractSafeList.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Landroid/os/Parcelable;",
        ">",
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable;"
    }
.end annotation


# instance fields
.field private blacklist mBuffer:[B


# direct methods
.method protected constructor blacklist <init>(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    .line 43
    .local p0, "this":Lcom/android/internal/inputmethod/AbstractSafeList;, "Lcom/android/internal/inputmethod/AbstractSafeList<TT;>;"
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    if-eqz p1, :cond_11

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    .line 45
    invoke-static {p1}, Lcom/android/internal/inputmethod/AbstractSafeList;->marshall(Ljava/util/List;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/inputmethod/AbstractSafeList;->mBuffer:[B

    .line 47
    :cond_11
    return-void
.end method

.method protected constructor blacklist <init>([B)V
    .registers 2
    .param p1, "buffer"    # [B

    .line 49
    .local p0, "this":Lcom/android/internal/inputmethod/AbstractSafeList;, "Lcom/android/internal/inputmethod/AbstractSafeList<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p1, p0, Lcom/android/internal/inputmethod/AbstractSafeList;->mBuffer:[B

    .line 51
    return-void
.end method

.method protected static blacklist extractFrom(Lcom/android/internal/inputmethod/AbstractSafeList;Landroid/os/Parcelable$Creator;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/os/Parcelable;",
            ">(",
            "Lcom/android/internal/inputmethod/AbstractSafeList<",
            "TT;>;",
            "Landroid/os/Parcelable$Creator<",
            "TT;>;)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 65
    .local p0, "from":Lcom/android/internal/inputmethod/AbstractSafeList;, "Lcom/android/internal/inputmethod/AbstractSafeList<TT;>;"
    .local p1, "creator":Landroid/os/Parcelable$Creator;, "Landroid/os/Parcelable$Creator<TT;>;"
    if-nez p0, :cond_8

    .line 66
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    .line 68
    :cond_8
    iget-object v0, p0, Lcom/android/internal/inputmethod/AbstractSafeList;->mBuffer:[B

    .line 69
    .local v0, "buf":[B
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/internal/inputmethod/AbstractSafeList;->mBuffer:[B

    .line 70
    if-eqz v0, :cond_16

    .line 71
    invoke-static {v0, p1}, Lcom/android/internal/inputmethod/AbstractSafeList;->unmarshall([BLandroid/os/Parcelable$Creator;)Ljava/util/List;

    move-result-object v1

    .line 72
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<TT;>;"
    if-eqz v1, :cond_16

    .line 73
    return-object v1

    .line 76
    .end local v1    # "list":Ljava/util/List;, "Ljava/util/List<TT;>;"
    :cond_16
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    return-object v1
.end method

.method public static blacklist marshall(Ljava/util/List;)[B
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/os/Parcelable;",
            ">(",
            "Ljava/util/List<",
            "TT;>;)[B"
        }
    .end annotation

    .line 96
    .local p0, "list":Ljava/util/List;, "Ljava/util/List<TT;>;"
    const/4 v0, 0x0

    .line 98
    .local v0, "parcel":Landroid/os/Parcel;
    :try_start_1
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    move-object v0, v1

    .line 99
    invoke-virtual {v0, p0}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 100
    invoke-virtual {v0}, Landroid/os/Parcel;->marshall()[B

    move-result-object v1
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_13

    .line 102
    if-eqz v0, :cond_12

    .line 103
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 100
    :cond_12
    return-object v1

    .line 102
    :catchall_13
    move-exception v1

    if-eqz v0, :cond_19

    .line 103
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 105
    :cond_19
    throw v1
.end method

.method public static blacklist unmarshall([BLandroid/os/Parcelable$Creator;)Ljava/util/List;
    .registers 5
    .param p0, "data"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/os/Parcelable;",
            ">([B",
            "Landroid/os/Parcelable$Creator<",
            "TT;>;)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 115
    .local p1, "creator":Landroid/os/Parcelable$Creator;, "Landroid/os/Parcelable$Creator<TT;>;"
    const/4 v0, 0x0

    .line 117
    .local v0, "parcel":Landroid/os/Parcel;
    :try_start_1
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    move-object v0, v1

    .line 118
    array-length v1, p0

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v2, v1}, Landroid/os/Parcel;->unmarshall([BII)V

    .line 119
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 120
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v1
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_18

    .line 122
    if-eqz v0, :cond_17

    .line 123
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 120
    :cond_17
    return-object v1

    .line 122
    :catchall_18
    move-exception v1

    if-eqz v0, :cond_1e

    .line 123
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 125
    :cond_1e
    throw v1
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 82
    .local p0, "this":Lcom/android/internal/inputmethod/AbstractSafeList;, "Lcom/android/internal/inputmethod/AbstractSafeList<TT;>;"
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 87
    .local p0, "this":Lcom/android/internal/inputmethod/AbstractSafeList;, "Lcom/android/internal/inputmethod/AbstractSafeList<TT;>;"
    iget-object v0, p0, Lcom/android/internal/inputmethod/AbstractSafeList;->mBuffer:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBlob([B)V

    .line 88
    return-void
.end method
