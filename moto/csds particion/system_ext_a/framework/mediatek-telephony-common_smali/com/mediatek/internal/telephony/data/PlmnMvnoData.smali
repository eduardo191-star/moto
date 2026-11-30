.class public Lcom/mediatek/internal/telephony/data/PlmnMvnoData;
.super Ljava/lang/Object;
.source "PlmnMvnoData.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mediatek/internal/telephony/data/PlmnMvnoData;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist m_cdmaImsi:Ljava/lang/String;

.field private final blacklist m_cdmaPlmn:Ljava/lang/String;

.field private final blacklist m_cdmaSpn:Ljava/lang/String;

.field private final blacklist m_gid1:Ljava/lang/String;

.field private final blacklist m_gsmImsi:Ljava/lang/String;

.field private final blacklist m_gsmPlmn:Ljava/lang/String;

.field private final blacklist m_gsmSpn:Ljava/lang/String;

.field private final blacklist m_impi:Ljava/lang/String;

.field private final blacklist m_pnn:Ljava/lang/String;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 101
    new-instance v0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData$1;

    invoke-direct {v0}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData$1;-><init>()V

    sput-object v0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_gsmPlmn:Ljava/lang/String;

    .line 72
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_cdmaPlmn:Ljava/lang/String;

    .line 73
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_gsmSpn:Ljava/lang/String;

    .line 74
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_cdmaSpn:Ljava/lang/String;

    .line 75
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_gsmImsi:Ljava/lang/String;

    .line 76
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_cdmaImsi:Ljava/lang/String;

    .line 77
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_gid1:Ljava/lang/String;

    .line 78
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_pnn:Ljava/lang/String;

    .line 79
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_impi:Ljava/lang/String;

    .line 80
    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10
    .param p1, "gsmPlmn"    # Ljava/lang/String;
    .param p2, "cdmaPlmn"    # Ljava/lang/String;
    .param p3, "gsmSpn"    # Ljava/lang/String;
    .param p4, "cdmaSpn"    # Ljava/lang/String;
    .param p5, "gsmImsi"    # Ljava/lang/String;
    .param p6, "cdmaImsi"    # Ljava/lang/String;
    .param p7, "gid1"    # Ljava/lang/String;
    .param p8, "pnn"    # Ljava/lang/String;
    .param p9, "impi"    # Ljava/lang/String;

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_gsmPlmn:Ljava/lang/String;

    .line 60
    iput-object p2, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_cdmaPlmn:Ljava/lang/String;

    .line 61
    iput-object p3, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_gsmSpn:Ljava/lang/String;

    .line 62
    iput-object p4, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_cdmaSpn:Ljava/lang/String;

    .line 63
    iput-object p5, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_gsmImsi:Ljava/lang/String;

    .line 64
    iput-object p6, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_cdmaImsi:Ljava/lang/String;

    .line 65
    iput-object p7, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_gid1:Ljava/lang/String;

    .line 66
    iput-object p8, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_pnn:Ljava/lang/String;

    .line 67
    iput-object p9, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_impi:Ljava/lang/String;

    .line 68
    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 95
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getCdmaImsi()Ljava/lang/String;
    .registers 2

    .line 141
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_cdmaImsi:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getCdmaNumeric()Ljava/lang/String;
    .registers 2

    .line 125
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_cdmaPlmn:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getCdmaSpn()Ljava/lang/String;
    .registers 2

    .line 133
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_cdmaSpn:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getGid1()Ljava/lang/String;
    .registers 2

    .line 145
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_gid1:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getGsmImsi()Ljava/lang/String;
    .registers 2

    .line 137
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_gsmImsi:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getGsmNumeric()Ljava/lang/String;
    .registers 2

    .line 121
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_gsmPlmn:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getGsmSpn()Ljava/lang/String;
    .registers 2

    .line 129
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_gsmSpn:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getImpi()Ljava/lang/String;
    .registers 2

    .line 153
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_impi:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getPnn()Ljava/lang/String;
    .registers 2

    .line 149
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_pnn:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 2

    .line 117
    const-string v0, "PlmnMvnoData(xxx)"

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "out"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 83
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_gsmPlmn:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 84
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_cdmaPlmn:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 85
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_gsmSpn:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 86
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_cdmaSpn:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 87
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_gsmImsi:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 88
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_cdmaImsi:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 89
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_gid1:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 90
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_pnn:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 91
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->m_impi:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 92
    return-void
.end method
