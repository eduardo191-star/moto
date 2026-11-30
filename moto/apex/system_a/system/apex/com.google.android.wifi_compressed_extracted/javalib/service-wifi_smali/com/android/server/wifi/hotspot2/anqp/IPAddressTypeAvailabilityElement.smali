.class public Lcom/android/server/wifi/hotspot2/anqp/IPAddressTypeAvailabilityElement;
.super Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;
.source "IPAddressTypeAvailabilityElement.java"


# static fields
.field public static final EXPECTED_BUFFER_LENGTH:I = 0x1

.field private static final IPV4_AVAILABILITY:Ljava/util/Set;

.field private static final IPV6_AVAILABILITY:Ljava/util/Set;


# instance fields
.field private final mV4Availability:I

.field private final mV6Availability:I


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 52
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/android/server/wifi/hotspot2/anqp/IPAddressTypeAvailabilityElement;->IPV4_AVAILABILITY:Ljava/util/Set;

    const/4 v1, 0x0

    .line 54
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x1

    .line 55
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x2

    .line 56
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x3

    .line 57
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x4

    .line 58
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x5

    .line 59
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x6

    .line 60
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 69
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/android/server/wifi/hotspot2/anqp/IPAddressTypeAvailabilityElement;->IPV6_AVAILABILITY:Ljava/util/Set;

    .line 71
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 72
    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 73
    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public constructor <init>(II)V
    .registers 4

    .line 84
    sget-object v0, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPIPAddrAvailability:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;-><init>(Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;)V

    .line 85
    iput p1, p0, Lcom/android/server/wifi/hotspot2/anqp/IPAddressTypeAvailabilityElement;->mV4Availability:I

    .line 86
    iput p2, p0, Lcom/android/server/wifi/hotspot2/anqp/IPAddressTypeAvailabilityElement;->mV6Availability:I

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/IPAddressTypeAvailabilityElement;
    .registers 4

    .line 98
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_33

    .line 102
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    and-int/lit16 v0, p0, 0xff

    and-int/lit8 p0, p0, 0x3

    .line 105
    sget-object v1, Lcom/android/server/wifi/hotspot2/anqp/IPAddressTypeAvailabilityElement;->IPV6_AVAILABILITY:Ljava/util/Set;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x2

    if-nez v1, :cond_1d

    move p0, v2

    :cond_1d
    shr-int/2addr v0, v2

    and-int/lit8 v0, v0, 0x3f

    .line 110
    sget-object v1, Lcom/android/server/wifi/hotspot2/anqp/IPAddressTypeAvailabilityElement;->IPV4_AVAILABILITY:Ljava/util/Set;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    const/4 v0, 0x7

    .line 114
    :cond_2d
    new-instance v1, Lcom/android/server/wifi/hotspot2/anqp/IPAddressTypeAvailabilityElement;

    invoke-direct {v1, v0, p0}, Lcom/android/server/wifi/hotspot2/anqp/IPAddressTypeAvailabilityElement;-><init>(II)V

    return-object v1

    .line 99
    :cond_33
    new-instance v0, Ljava/net/ProtocolException;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected buffer length: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 130
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/hotspot2/anqp/IPAddressTypeAvailabilityElement;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 133
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/anqp/IPAddressTypeAvailabilityElement;

    .line 134
    iget v1, p0, Lcom/android/server/wifi/hotspot2/anqp/IPAddressTypeAvailabilityElement;->mV4Availability:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/anqp/IPAddressTypeAvailabilityElement;->mV4Availability:I

    if-ne v1, v3, :cond_19

    iget p0, p0, Lcom/android/server/wifi/hotspot2/anqp/IPAddressTypeAvailabilityElement;->mV6Availability:I

    iget p1, p1, Lcom/android/server/wifi/hotspot2/anqp/IPAddressTypeAvailabilityElement;->mV6Availability:I

    if-ne p0, p1, :cond_19

    return v0

    :cond_19
    return v2
.end method

.method public hashCode()I
    .registers 2

    .line 139
    iget v0, p0, Lcom/android/server/wifi/hotspot2/anqp/IPAddressTypeAvailabilityElement;->mV4Availability:I

    iget p0, p0, Lcom/android/server/wifi/hotspot2/anqp/IPAddressTypeAvailabilityElement;->mV6Availability:I

    add-int/lit8 p0, p0, 0x2

    shl-int p0, v0, p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 144
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "IPAddressTypeAvailability{mV4Availability="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/hotspot2/anqp/IPAddressTypeAvailabilityElement;->mV4Availability:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mV6Availability="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/hotspot2/anqp/IPAddressTypeAvailabilityElement;->mV6Availability:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
