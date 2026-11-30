.class Lcom/mediatek/internal/telephony/TrafficDescriptor$1;
.super Ljava/lang/Object;
.source "TrafficDescriptor.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/TrafficDescriptor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/mediatek/internal/telephony/TrafficDescriptor;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Lcom/mediatek/internal/telephony/TrafficDescriptor;
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 79
    new-instance v0, Lcom/mediatek/internal/telephony/TrafficDescriptor;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/mediatek/internal/telephony/TrafficDescriptor;-><init>(Landroid/os/Parcel;Lcom/mediatek/internal/telephony/TrafficDescriptor-IA;)V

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

    .line 76
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/TrafficDescriptor$1;->createFromParcel(Landroid/os/Parcel;)Lcom/mediatek/internal/telephony/TrafficDescriptor;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newArray(I)[Lcom/mediatek/internal/telephony/TrafficDescriptor;
    .registers 3
    .param p1, "size"    # I

    .line 84
    new-array v0, p1, [Lcom/mediatek/internal/telephony/TrafficDescriptor;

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

    .line 76
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/TrafficDescriptor$1;->newArray(I)[Lcom/mediatek/internal/telephony/TrafficDescriptor;

    move-result-object p1

    return-object p1
.end method
