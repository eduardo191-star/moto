.class public abstract Lcom/android/server/wifi/hotspot2/anqp/ANQPParser;
.super Ljava/lang/Object;
.source "ANQPParser.java"


# static fields
.field public static final VENDOR_SPECIFIC_HS20_OI:I = 0x506f9a

.field public static final VENDOR_SPECIFIC_HS20_TYPE:I = 0x11


# direct methods
.method public static parseElement(Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;
    .registers 4

    .line 60
    sget-object v0, Lcom/android/server/wifi/hotspot2/anqp/ANQPParser$1;->$SwitchMap$com$android$server$wifi$hotspot2$anqp$Constants$ANQPElementType:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_48

    .line 78
    new-instance p1, Ljava/net/ProtocolException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown element ID: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 76
    :pswitch_1f
    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/anqp/VenueUrlElement;->parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/VenueUrlElement;

    move-result-object p0

    return-object p0

    .line 74
    :pswitch_24
    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/anqp/ANQPParser;->parseVendorSpecificElement(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;

    move-result-object p0

    return-object p0

    .line 72
    :pswitch_29
    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/anqp/DomainNameElement;->parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/DomainNameElement;

    move-result-object p0

    return-object p0

    .line 70
    :pswitch_2e
    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/anqp/ThreeGPPNetworkElement;->parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/ThreeGPPNetworkElement;

    move-result-object p0

    return-object p0

    .line 68
    :pswitch_33
    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/anqp/NAIRealmElement;->parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/NAIRealmElement;

    move-result-object p0

    return-object p0

    .line 66
    :pswitch_38
    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/anqp/IPAddressTypeAvailabilityElement;->parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/IPAddressTypeAvailabilityElement;

    move-result-object p0

    return-object p0

    .line 64
    :pswitch_3d
    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/anqp/RoamingConsortiumElement;->parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/RoamingConsortiumElement;

    move-result-object p0

    return-object p0

    .line 62
    :pswitch_42
    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/anqp/VenueNameElement;->parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/VenueNameElement;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_48
    .packed-switch 0x1
        :pswitch_42
        :pswitch_3d
        :pswitch_38
        :pswitch_33
        :pswitch_2e
        :pswitch_29
        :pswitch_24
        :pswitch_1f
    .end packed-switch
.end method

.method public static parseHS20Element(Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;
    .registers 4

    .line 93
    sget-object v0, Lcom/android/server/wifi/hotspot2/anqp/ANQPParser$1;->$SwitchMap$com$android$server$wifi$hotspot2$anqp$Constants$ANQPElementType:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_34

    .line 103
    new-instance p1, Ljava/net/ProtocolException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown element ID: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 101
    :pswitch_1f
    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/anqp/HSOsuProvidersElement;->parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/HSOsuProvidersElement;

    move-result-object p0

    return-object p0

    .line 99
    :pswitch_24
    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/anqp/HSConnectionCapabilityElement;->parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/HSConnectionCapabilityElement;

    move-result-object p0

    return-object p0

    .line 97
    :pswitch_29
    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;

    move-result-object p0

    return-object p0

    .line 95
    :pswitch_2e
    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/anqp/HSFriendlyNameElement;->parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/HSFriendlyNameElement;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_34
    .packed-switch 0x9
        :pswitch_2e
        :pswitch_29
        :pswitch_24
        :pswitch_1f
    .end packed-switch
.end method

.method private static parseVendorSpecificElement(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;
    .registers 5

    .line 122
    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    const/4 v1, 0x3

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/ByteBufferReader;->readInteger(Ljava/nio/ByteBuffer;Ljava/nio/ByteOrder;I)J

    move-result-wide v0

    long-to-int v0, v0

    .line 123
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    const v2, 0x506f9a

    if-ne v0, v2, :cond_32

    const/16 v2, 0x11

    if-ne v1, v2, :cond_32

    .line 129
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    .line 130
    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/anqp/Constants;->mapHS20Element(I)Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    move-result-object v1

    if-eqz v1, :cond_2b

    .line 134
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    .line 135
    invoke-static {v1, p0}, Lcom/android/server/wifi/hotspot2/anqp/ANQPParser;->parseHS20Element(Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;

    move-result-object p0

    return-object p0

    .line 132
    :cond_2b
    const-string p0, "Unsupported subtype: "

    invoke-static {p0, v0}, Lcom/android/server/wifi/hotspot2/anqp/I18Name$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0

    .line 126
    :cond_32
    new-instance p0, Ljava/net/ProtocolException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unsupported vendor specific OI="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " type="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
