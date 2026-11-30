.class public Lcom/android/server/wifi/hotspot2/anqp/eap/EAPMethod;
.super Ljava/lang/Object;
.source "EAPMethod.java"


# instance fields
.field private final mAuthParams:Ljava/util/Map;

.field private final mEAPMethodID:I


# direct methods
.method public constructor <init>(ILjava/util/Map;)V
    .registers 3

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput p1, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/EAPMethod;->mEAPMethodID:I

    .line 45
    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/EAPMethod;->mAuthParams:Ljava/util/Map;

    return-void
.end method

.method private static addAuthParam(Ljava/util/Map;Lcom/android/server/wifi/hotspot2/anqp/eap/AuthParam;)V
    .registers 4

    .line 117
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/anqp/eap/AuthParam;->getAuthTypeID()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-nez v0, :cond_20

    .line 119
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 120
    invoke-virtual {p1}, Lcom/android/server/wifi/hotspot2/anqp/eap/AuthParam;->getAuthTypeID()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p0, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    :cond_20
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/eap/EAPMethod;
    .registers 5

    .line 58
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    .line 59
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    if-gt v0, v1, :cond_2f

    .line 63
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    .line 64
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    .line 65
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    :goto_1d
    if-lez v1, :cond_29

    .line 67
    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/anqp/eap/EAPMethod;->parseAuthParam(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/eap/AuthParam;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/server/wifi/hotspot2/anqp/eap/EAPMethod;->addAuthParam(Ljava/util/Map;Lcom/android/server/wifi/hotspot2/anqp/eap/AuthParam;)V

    add-int/lit8 v1, v1, -0x1

    goto :goto_1d

    .line 70
    :cond_29
    new-instance p0, Lcom/android/server/wifi/hotspot2/anqp/eap/EAPMethod;

    invoke-direct {p0, v0, v2}, Lcom/android/server/wifi/hotspot2/anqp/eap/EAPMethod;-><init>(ILjava/util/Map;)V

    return-object p0

    .line 60
    :cond_2f
    const-string p0, "Invalid data length: "

    invoke-static {p0, v0}, Lcom/android/server/wifi/hotspot2/anqp/I18Name$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static parseAuthParam(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/eap/AuthParam;
    .registers 5

    .line 86
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    .line 87
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    const/16 v2, 0xdd

    if-eq v0, v2, :cond_3a

    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch v0, :pswitch_data_40

    .line 104
    const-string p0, "Unknow Auth Type ID: "

    invoke-static {p0, v0}, Lcom/android/server/wifi/hotspot2/anqp/I18Name$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0

    .line 100
    :pswitch_1c
    invoke-static {p0, v1, v3}, Lcom/android/server/wifi/hotspot2/anqp/eap/CredentialType;->parse(Ljava/nio/ByteBuffer;IZ)Lcom/android/server/wifi/hotspot2/anqp/eap/CredentialType;

    move-result-object p0

    return-object p0

    .line 98
    :pswitch_21
    invoke-static {p0, v1, v2}, Lcom/android/server/wifi/hotspot2/anqp/eap/CredentialType;->parse(Ljava/nio/ByteBuffer;IZ)Lcom/android/server/wifi/hotspot2/anqp/eap/CredentialType;

    move-result-object p0

    return-object p0

    .line 96
    :pswitch_26
    invoke-static {p0, v1, v3}, Lcom/android/server/wifi/hotspot2/anqp/eap/ExpandedEAPMethod;->parse(Ljava/nio/ByteBuffer;IZ)Lcom/android/server/wifi/hotspot2/anqp/eap/ExpandedEAPMethod;

    move-result-object p0

    return-object p0

    .line 94
    :pswitch_2b
    invoke-static {p0, v1}, Lcom/android/server/wifi/hotspot2/anqp/eap/InnerAuthEAP;->parse(Ljava/nio/ByteBuffer;I)Lcom/android/server/wifi/hotspot2/anqp/eap/InnerAuthEAP;

    move-result-object p0

    return-object p0

    .line 92
    :pswitch_30
    invoke-static {p0, v1}, Lcom/android/server/wifi/hotspot2/anqp/eap/NonEAPInnerAuth;->parse(Ljava/nio/ByteBuffer;I)Lcom/android/server/wifi/hotspot2/anqp/eap/NonEAPInnerAuth;

    move-result-object p0

    return-object p0

    .line 90
    :pswitch_35
    invoke-static {p0, v1, v2}, Lcom/android/server/wifi/hotspot2/anqp/eap/ExpandedEAPMethod;->parse(Ljava/nio/ByteBuffer;IZ)Lcom/android/server/wifi/hotspot2/anqp/eap/ExpandedEAPMethod;

    move-result-object p0

    return-object p0

    .line 102
    :cond_3a
    invoke-static {p0, v1}, Lcom/android/server/wifi/hotspot2/anqp/eap/VendorSpecificAuth;->parse(Ljava/nio/ByteBuffer;I)Lcom/android/server/wifi/hotspot2/anqp/eap/VendorSpecificAuth;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_40
    .packed-switch 0x1
        :pswitch_35
        :pswitch_30
        :pswitch_2b
        :pswitch_26
        :pswitch_21
        :pswitch_1c
    .end packed-switch
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 138
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/hotspot2/anqp/eap/EAPMethod;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 141
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/anqp/eap/EAPMethod;

    .line 142
    iget v1, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/EAPMethod;->mEAPMethodID:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/anqp/eap/EAPMethod;->mEAPMethodID:I

    if-ne v1, v3, :cond_1d

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/EAPMethod;->mAuthParams:Ljava/util/Map;

    iget-object p1, p1, Lcom/android/server/wifi/hotspot2/anqp/eap/EAPMethod;->mAuthParams:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1d

    return v0

    :cond_1d
    return v2
.end method

.method public hashCode()I
    .registers 2

    .line 147
    iget v0, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/EAPMethod;->mEAPMethodID:I

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/EAPMethod;->mAuthParams:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 152
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "EAPMethod{mEAPMethodID="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/EAPMethod;->mEAPMethodID:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mAuthParams="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/EAPMethod;->mAuthParams:Ljava/util/Map;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
