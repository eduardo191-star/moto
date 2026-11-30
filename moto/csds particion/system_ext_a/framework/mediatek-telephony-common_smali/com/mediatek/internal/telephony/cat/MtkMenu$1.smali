.class Lcom/mediatek/internal/telephony/cat/MtkMenu$1;
.super Ljava/lang/Object;
.source "MtkMenu.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/cat/MtkMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/mediatek/internal/telephony/cat/MtkMenu;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Lcom/mediatek/internal/telephony/cat/MtkMenu;
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 89
    new-instance v0, Lcom/mediatek/internal/telephony/cat/MtkMenu;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/mediatek/internal/telephony/cat/MtkMenu;-><init>(Landroid/os/Parcel;Lcom/mediatek/internal/telephony/cat/MtkMenu-IA;)V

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

    .line 86
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/cat/MtkMenu$1;->createFromParcel(Landroid/os/Parcel;)Lcom/mediatek/internal/telephony/cat/MtkMenu;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newArray(I)[Lcom/mediatek/internal/telephony/cat/MtkMenu;
    .registers 3
    .param p1, "size"    # I

    .line 94
    new-array v0, p1, [Lcom/mediatek/internal/telephony/cat/MtkMenu;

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

    .line 86
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/cat/MtkMenu$1;->newArray(I)[Lcom/mediatek/internal/telephony/cat/MtkMenu;

    move-result-object p1

    return-object p1
.end method
