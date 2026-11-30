.class public Lcom/mediatek/internal/telephony/cat/MtkMenu;
.super Lcom/android/internal/telephony/cat/Menu;
.source "MtkMenu.java"


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mediatek/internal/telephony/cat/MtkMenu;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public blacklist nextActionIndicator:[B


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 86
    new-instance v0, Lcom/mediatek/internal/telephony/cat/MtkMenu$1;

    invoke-direct {v0}, Lcom/mediatek/internal/telephony/cat/MtkMenu$1;-><init>()V

    sput-object v0, Lcom/mediatek/internal/telephony/cat/MtkMenu;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 60
    invoke-direct {p0}, Lcom/android/internal/telephony/cat/Menu;-><init>()V

    .line 61
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/cat/MtkMenu;->nextActionIndicator:[B

    .line 62
    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 65
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/cat/Menu;-><init>(Landroid/os/Parcel;)V

    .line 66
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 67
    .local v0, "naiLen":I
    if-gtz v0, :cond_d

    .line 68
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/internal/telephony/cat/MtkMenu;->nextActionIndicator:[B

    goto :goto_16

    .line 70
    :cond_d
    new-array v1, v0, [B

    iput-object v1, p0, Lcom/mediatek/internal/telephony/cat/MtkMenu;->nextActionIndicator:[B

    .line 71
    iget-object v1, p0, Lcom/mediatek/internal/telephony/cat/MtkMenu;->nextActionIndicator:[B

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readByteArray([B)V

    .line 73
    :goto_16
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Lcom/mediatek/internal/telephony/cat/MtkMenu-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/cat/MtkMenu;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 78
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/cat/Menu;->writeToParcel(Landroid/os/Parcel;I)V

    .line 80
    iget-object v0, p0, Lcom/mediatek/internal/telephony/cat/MtkMenu;->nextActionIndicator:[B

    if-nez v0, :cond_9

    const/4 v0, -0x1

    goto :goto_c

    :cond_9
    iget-object v0, p0, Lcom/mediatek/internal/telephony/cat/MtkMenu;->nextActionIndicator:[B

    array-length v0, v0

    :goto_c
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 81
    iget-object v0, p0, Lcom/mediatek/internal/telephony/cat/MtkMenu;->nextActionIndicator:[B

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/mediatek/internal/telephony/cat/MtkMenu;->nextActionIndicator:[B

    array-length v0, v0

    if-lez v0, :cond_1d

    .line 82
    iget-object v0, p0, Lcom/mediatek/internal/telephony/cat/MtkMenu;->nextActionIndicator:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 84
    :cond_1d
    return-void
.end method
