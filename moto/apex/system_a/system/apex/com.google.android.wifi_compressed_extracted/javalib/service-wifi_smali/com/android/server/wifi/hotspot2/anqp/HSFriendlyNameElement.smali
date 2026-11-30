.class public Lcom/android/server/wifi/hotspot2/anqp/HSFriendlyNameElement;
.super Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;
.source "HSFriendlyNameElement.java"


# static fields
.field public static final MAXIMUM_OPERATOR_NAME_LENGTH:I = 0xfc


# instance fields
.field private final mNames:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 3

    .line 38
    sget-object v0, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->HSFriendlyName:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;-><init>(Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;)V

    .line 39
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/anqp/HSFriendlyNameElement;->mNames:Ljava/util/List;

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/HSFriendlyNameElement;
    .registers 5

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 53
    :goto_5
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_29

    .line 54
    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/anqp/I18Name;->parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/I18Name;

    move-result-object v1

    .line 57
    invoke-virtual {v1}, Lcom/android/server/wifi/hotspot2/anqp/I18Name;->getText()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    array-length v2, v2

    const/16 v3, 0xfc

    if-gt v2, v3, :cond_22

    .line 62
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 59
    :cond_22
    const-string p0, "Operator Name exceeds the maximum allowed "

    invoke-static {p0, v2}, Lcom/android/server/wifi/hotspot2/anqp/I18Name$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0

    .line 64
    :cond_29
    new-instance p0, Lcom/android/server/wifi/hotspot2/anqp/HSFriendlyNameElement;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/anqp/HSFriendlyNameElement;-><init>(Ljava/util/List;)V

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p0, 0x1

    return p0

    .line 76
    :cond_4
    instance-of v0, p1, Lcom/android/server/wifi/hotspot2/anqp/HSFriendlyNameElement;

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 79
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/anqp/HSFriendlyNameElement;

    .line 80
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSFriendlyNameElement;->mNames:Ljava/util/List;

    iget-object p1, p1, Lcom/android/server/wifi/hotspot2/anqp/HSFriendlyNameElement;->mNames:Ljava/util/List;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public hashCode()I
    .registers 1

    .line 85
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSFriendlyNameElement;->mNames:Ljava/util/List;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "HSFriendlyName{mNames="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSFriendlyNameElement;->mNames:Ljava/util/List;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
