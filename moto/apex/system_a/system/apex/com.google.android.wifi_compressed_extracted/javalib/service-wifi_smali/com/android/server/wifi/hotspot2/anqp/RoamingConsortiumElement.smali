.class public Lcom/android/server/wifi/hotspot2/anqp/RoamingConsortiumElement;
.super Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;
.source "RoamingConsortiumElement.java"


# static fields
.field public static final MAXIMUM_OI_LENGTH:I = 0x8

.field public static final MINIMUM_OI_LENGTH:I = 0x1


# instance fields
.field private final mOIs:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 3

    .line 38
    sget-object v0, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPRoamingConsortium:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;-><init>(Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;)V

    .line 39
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/anqp/RoamingConsortiumElement;->mOIs:Ljava/util/List;

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/RoamingConsortiumElement;
    .registers 4

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 53
    :goto_5
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 54
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    const/4 v2, 0x1

    if-lt v1, v2, :cond_26

    const/16 v2, 0x8

    if-gt v1, v2, :cond_26

    .line 58
    sget-object v2, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-static {p0, v2, v1}, Lcom/android/server/wifi/ByteBufferReader;->readInteger(Ljava/nio/ByteBuffer;Ljava/nio/ByteOrder;I)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 56
    :cond_26
    const-string p0, "Bad OI length: "

    invoke-static {p0, v1}, Lcom/android/server/wifi/hotspot2/anqp/I18Name$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0

    .line 60
    :cond_2d
    new-instance p0, Lcom/android/server/wifi/hotspot2/anqp/RoamingConsortiumElement;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/anqp/RoamingConsortiumElement;-><init>(Ljava/util/List;)V

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p0, 0x1

    return p0

    .line 72
    :cond_4
    instance-of v0, p1, Lcom/android/server/wifi/hotspot2/anqp/RoamingConsortiumElement;

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 75
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/anqp/RoamingConsortiumElement;

    .line 76
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/RoamingConsortiumElement;->mOIs:Ljava/util/List;

    iget-object p1, p1, Lcom/android/server/wifi/hotspot2/anqp/RoamingConsortiumElement;->mOIs:Ljava/util/List;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getOIs()Ljava/util/List;
    .registers 1

    .line 64
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/RoamingConsortiumElement;->mOIs:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .registers 1

    .line 81
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/RoamingConsortiumElement;->mOIs:Ljava/util/List;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RoamingConsortium{mOis=["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/RoamingConsortiumElement;->mOIs:Ljava/util/List;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/Utils;->roamingConsortiumsToString(Ljava/util/Collection;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "]}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
