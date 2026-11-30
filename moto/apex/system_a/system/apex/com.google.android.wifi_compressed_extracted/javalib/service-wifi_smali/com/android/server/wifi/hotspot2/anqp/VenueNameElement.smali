.class public Lcom/android/server/wifi/hotspot2/anqp/VenueNameElement;
.super Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;
.source "VenueNameElement.java"


# static fields
.field public static final MAXIMUM_VENUE_NAME_LENGTH:I = 0xfc

.field public static final VENUE_INFO_LENGTH:I = 0x2


# instance fields
.field private final mNames:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 3

    .line 57
    sget-object v0, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPVenueName:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;-><init>(Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;)V

    .line 58
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/anqp/VenueNameElement;->mNames:Ljava/util/List;

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/VenueNameElement;
    .registers 5

    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x2

    if-ge v0, v1, :cond_a

    .line 73
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 76
    :cond_a
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 77
    :goto_f
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_33

    .line 78
    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/anqp/I18Name;->parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/I18Name;

    move-result-object v1

    .line 80
    invoke-virtual {v1}, Lcom/android/server/wifi/hotspot2/anqp/I18Name;->getText()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    array-length v2, v2

    const/16 v3, 0xfc

    if-gt v2, v3, :cond_2c

    .line 84
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f

    .line 82
    :cond_2c
    const-string p0, "Venue Name exceeds the maximum allowed "

    invoke-static {p0, v2}, Lcom/android/server/wifi/hotspot2/anqp/I18Name$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0

    .line 86
    :cond_33
    new-instance p0, Lcom/android/server/wifi/hotspot2/anqp/VenueNameElement;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/anqp/VenueNameElement;-><init>(Ljava/util/List;)V

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p0, 0x1

    return p0

    .line 98
    :cond_4
    instance-of v0, p1, Lcom/android/server/wifi/hotspot2/anqp/VenueNameElement;

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 101
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/anqp/VenueNameElement;

    .line 102
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/VenueNameElement;->mNames:Ljava/util/List;

    iget-object p1, p1, Lcom/android/server/wifi/hotspot2/anqp/VenueNameElement;->mNames:Ljava/util/List;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getNames()Ljava/util/List;
    .registers 1

    .line 90
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/VenueNameElement;->mNames:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .registers 1

    .line 107
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/VenueNameElement;->mNames:Ljava/util/List;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "VenueName{ mNames="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/VenueNameElement;->mNames:Ljava/util/List;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
