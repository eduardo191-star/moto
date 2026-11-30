.class public final Lcom/mediatek/internal/telephony/IpDescriptors;
.super Ljava/lang/Object;
.source "IpDescriptors.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mediatek/internal/telephony/IpDescriptors;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blacklist destPort:I

.field private blacklist destPortEndRange:I

.field private blacklist destPortStartRange:I

.field private blacklist ipv4:Ljava/lang/String;

.field private blacklist ipv6:Ljava/lang/String;

.field private blacklist maskV4:Ljava/lang/String;

.field private blacklist prefixLength:I

.field private blacklist protocol:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 137
    new-instance v0, Lcom/mediatek/internal/telephony/IpDescriptors$1;

    invoke-direct {v0}, Lcom/mediatek/internal/telephony/IpDescriptors$1;-><init>()V

    sput-object v0, Lcom/mediatek/internal/telephony/IpDescriptors;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->ipv4:Ljava/lang/String;

    .line 92
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->maskV4:Ljava/lang/String;

    .line 93
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->ipv6:Ljava/lang/String;

    .line 94
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->prefixLength:I

    .line 95
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->destPort:I

    .line 96
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->destPortStartRange:I

    .line 97
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->destPortEndRange:I

    .line 98
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->protocol:I

    .line 99
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Lcom/mediatek/internal/telephony/IpDescriptors-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/IpDescriptors;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method protected constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIII)V
    .registers 9
    .param p1, "ipv4"    # Ljava/lang/String;
    .param p2, "maskV4"    # Ljava/lang/String;
    .param p3, "ipv6"    # Ljava/lang/String;
    .param p4, "prefixLength"    # I
    .param p5, "destPort"    # I
    .param p6, "destPortStartRange"    # I
    .param p7, "destPortEndRange"    # I
    .param p8, "protocol"    # I

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 109
    iput-object p1, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->ipv4:Ljava/lang/String;

    .line 110
    iput-object p2, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->maskV4:Ljava/lang/String;

    .line 111
    iput-object p3, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->ipv6:Ljava/lang/String;

    .line 112
    iput p4, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->prefixLength:I

    .line 113
    iput p5, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->destPort:I

    .line 114
    iput p6, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->destPortStartRange:I

    .line 115
    iput p7, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->destPortEndRange:I

    .line 116
    iput p8, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->protocol:I

    .line 117
    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 133
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "obj"    # Ljava/lang/Object;

    .line 165
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 166
    return v0

    .line 168
    :cond_4
    const/4 v1, 0x1

    if-ne p0, p1, :cond_8

    .line 169
    return v1

    .line 171
    :cond_8
    instance-of v2, p1, Lcom/mediatek/internal/telephony/IpDescriptors;

    if-eqz v2, :cond_5f

    .line 172
    move-object v2, p1

    check-cast v2, Lcom/mediatek/internal/telephony/IpDescriptors;

    .line 173
    .local v2, "ipDescriptors":Lcom/mediatek/internal/telephony/IpDescriptors;
    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/IpDescriptors;->getIpv4()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->ipv4:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5d

    .line 174
    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/IpDescriptors;->getMaskV4()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->maskV4:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5d

    .line 175
    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/IpDescriptors;->getIpv6()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->ipv6:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5d

    .line 176
    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/IpDescriptors;->getPrefixLength()I

    move-result v3

    iget v4, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->prefixLength:I

    if-ne v3, v4, :cond_5d

    .line 177
    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/IpDescriptors;->getDestPort()I

    move-result v3

    iget v4, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->destPort:I

    if-ne v3, v4, :cond_5d

    .line 178
    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/IpDescriptors;->getProtocol()I

    move-result v3

    iget v4, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->protocol:I

    if-ne v3, v4, :cond_5d

    .line 179
    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/IpDescriptors;->getDestPortStartRange()I

    move-result v3

    iget v4, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->destPortStartRange:I

    if-ne v3, v4, :cond_5d

    .line 180
    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/IpDescriptors;->getDestPortEndRange()I

    move-result v3

    iget v4, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->destPortEndRange:I

    if-ne v3, v4, :cond_5d

    move v0, v1

    goto :goto_5e

    :cond_5d
    nop

    .line 173
    :goto_5e
    return v0

    .line 183
    .end local v2    # "ipDescriptors":Lcom/mediatek/internal/telephony/IpDescriptors;
    :cond_5f
    return v0
.end method

.method public blacklist getDestPort()I
    .registers 2

    .line 72
    iget v0, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->destPort:I

    return v0
.end method

.method public blacklist getDestPortEndRange()I
    .registers 2

    .line 80
    iget v0, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->destPortEndRange:I

    return v0
.end method

.method public blacklist getDestPortStartRange()I
    .registers 2

    .line 76
    iget v0, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->destPortStartRange:I

    return v0
.end method

.method public blacklist getIpv4()Ljava/lang/String;
    .registers 2

    .line 56
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->ipv4:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getIpv6()Ljava/lang/String;
    .registers 2

    .line 64
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->ipv6:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getMaskV4()Ljava/lang/String;
    .registers 2

    .line 60
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->maskV4:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getPrefixLength()I
    .registers 2

    .line 68
    iget v0, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->prefixLength:I

    return v0
.end method

.method public blacklist getProtocol()I
    .registers 2

    .line 84
    iget v0, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->protocol:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 9

    .line 188
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->ipv4:Ljava/lang/String;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->maskV4:Ljava/lang/String;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->ipv6:Ljava/lang/String;

    iget v3, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->prefixLength:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v4, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->destPort:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v5, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->destPortStartRange:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v6, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->destPortEndRange:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget v7, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->protocol:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array/range {v0 .. v7}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public blacklist setDestPort(I)V
    .registers 2
    .param p1, "destPort"    # I

    .line 39
    iput p1, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->destPort:I

    .line 40
    return-void
.end method

.method public blacklist setDestPortEndRange(I)V
    .registers 2
    .param p1, "destPortEndRange"    # I

    .line 47
    iput p1, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->destPortEndRange:I

    .line 48
    return-void
.end method

.method public blacklist setDestPortStartRange(I)V
    .registers 2
    .param p1, "destPortStartRange"    # I

    .line 43
    iput p1, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->destPortStartRange:I

    .line 44
    return-void
.end method

.method public blacklist setIpv4(Ljava/lang/String;)V
    .registers 2
    .param p1, "ipv4"    # Ljava/lang/String;

    .line 23
    iput-object p1, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->ipv4:Ljava/lang/String;

    .line 24
    return-void
.end method

.method public blacklist setIpv6(Ljava/lang/String;)V
    .registers 2
    .param p1, "ipv6"    # Ljava/lang/String;

    .line 31
    iput-object p1, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->ipv6:Ljava/lang/String;

    .line 32
    return-void
.end method

.method public blacklist setMaskV4(Ljava/lang/String;)V
    .registers 2
    .param p1, "maskV4"    # Ljava/lang/String;

    .line 27
    iput-object p1, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->maskV4:Ljava/lang/String;

    .line 28
    return-void
.end method

.method public blacklist setPrefixLength(I)V
    .registers 2
    .param p1, "prefixLength"    # I

    .line 35
    iput p1, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->prefixLength:I

    .line 36
    return-void
.end method

.method public blacklist setProtocol(I)V
    .registers 2
    .param p1, "protocol"    # I

    .line 51
    iput p1, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->protocol:I

    .line 52
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 151
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "IpDescriptors{ipv4=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->ipv4:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", maskV4=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->maskV4:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", ipv6=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->ipv6:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", prefixLength="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->prefixLength:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", destPort="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->destPort:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", destPortStartRange="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->destPortStartRange:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", destPortEndRange="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->destPortEndRange:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", protocol="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->protocol:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 121
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->ipv4:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 122
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->maskV4:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 123
    iget-object v0, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->ipv6:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 124
    iget v0, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->prefixLength:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 125
    iget v0, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->destPort:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 126
    iget v0, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->destPortStartRange:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 127
    iget v0, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->destPortEndRange:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 128
    iget v0, p0, Lcom/mediatek/internal/telephony/IpDescriptors;->protocol:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 129
    return-void
.end method
