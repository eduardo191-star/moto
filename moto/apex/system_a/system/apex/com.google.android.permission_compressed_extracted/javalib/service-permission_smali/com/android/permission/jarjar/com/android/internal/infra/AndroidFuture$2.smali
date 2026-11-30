.class Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture$2;
.super Ljava/lang/Object;
.source "AndroidFuture.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 638
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;
    .registers 2

    .line 640
    new-instance p0, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;

    invoke-direct {p0, p1}, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;-><init>(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 638
    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture$2;->createFromParcel(Landroid/os/Parcel;)Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;
    .registers 2

    .line 644
    new-array p0, p1, [Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 638
    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture$2;->newArray(I)[Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;

    move-result-object p0

    return-object p0
.end method
