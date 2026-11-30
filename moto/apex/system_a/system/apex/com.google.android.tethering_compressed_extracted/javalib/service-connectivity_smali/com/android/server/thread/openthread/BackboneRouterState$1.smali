.class Lcom/android/server/thread/openthread/BackboneRouterState$1;
.super Ljava/lang/Object;
.source "BackboneRouterState.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/thread/openthread/BackboneRouterState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/server/thread/openthread/BackboneRouterState;
    .registers 2

    .line 21
    new-instance p0, Lcom/android/server/thread/openthread/BackboneRouterState;

    invoke-direct {p0}, Lcom/android/server/thread/openthread/BackboneRouterState;-><init>()V

    .line 22
    invoke-virtual {p0, p1}, Lcom/android/server/thread/openthread/BackboneRouterState;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 18
    invoke-virtual {p0, p1}, Lcom/android/server/thread/openthread/BackboneRouterState$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/server/thread/openthread/BackboneRouterState;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/server/thread/openthread/BackboneRouterState;
    .registers 2

    .line 27
    new-array p0, p1, [Lcom/android/server/thread/openthread/BackboneRouterState;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 18
    invoke-virtual {p0, p1}, Lcom/android/server/thread/openthread/BackboneRouterState$1;->newArray(I)[Lcom/android/server/thread/openthread/BackboneRouterState;

    move-result-object p0

    return-object p0
.end method
