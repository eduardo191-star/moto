.class Lcom/android/server/thread/openthread/DnsTxtAttribute$1;
.super Ljava/lang/Object;
.source "DnsTxtAttribute.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/thread/openthread/DnsTxtAttribute;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/server/thread/openthread/DnsTxtAttribute;
    .registers 2

    .line 35
    invoke-static {p1}, Lcom/android/server/thread/openthread/DnsTxtAttribute;->-$$Nest$sminternalCreateFromParcel(Landroid/os/Parcel;)Lcom/android/server/thread/openthread/DnsTxtAttribute;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 32
    invoke-virtual {p0, p1}, Lcom/android/server/thread/openthread/DnsTxtAttribute$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/server/thread/openthread/DnsTxtAttribute;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/server/thread/openthread/DnsTxtAttribute;
    .registers 2

    .line 39
    new-array p0, p1, [Lcom/android/server/thread/openthread/DnsTxtAttribute;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 32
    invoke-virtual {p0, p1}, Lcom/android/server/thread/openthread/DnsTxtAttribute$1;->newArray(I)[Lcom/android/server/thread/openthread/DnsTxtAttribute;

    move-result-object p0

    return-object p0
.end method
