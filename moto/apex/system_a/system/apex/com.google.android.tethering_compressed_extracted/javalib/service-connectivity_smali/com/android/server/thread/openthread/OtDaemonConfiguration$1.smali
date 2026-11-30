.class Lcom/android/server/thread/openthread/OtDaemonConfiguration$1;
.super Ljava/lang/Object;
.source "OtDaemonConfiguration.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/thread/openthread/OtDaemonConfiguration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/server/thread/openthread/OtDaemonConfiguration;
    .registers 2

    .line 89
    invoke-static {p1}, Lcom/android/server/thread/openthread/OtDaemonConfiguration;->-$$Nest$sminternalCreateFromParcel(Landroid/os/Parcel;)Lcom/android/server/thread/openthread/OtDaemonConfiguration;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 86
    invoke-virtual {p0, p1}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/server/thread/openthread/OtDaemonConfiguration;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/server/thread/openthread/OtDaemonConfiguration;
    .registers 2

    .line 93
    new-array p0, p1, [Lcom/android/server/thread/openthread/OtDaemonConfiguration;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 86
    invoke-virtual {p0, p1}, Lcom/android/server/thread/openthread/OtDaemonConfiguration$1;->newArray(I)[Lcom/android/server/thread/openthread/OtDaemonConfiguration;

    move-result-object p0

    return-object p0
.end method
