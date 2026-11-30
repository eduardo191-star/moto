.class public abstract Lcom/android/server/uwb/secure/csml/FiRaCommand;
.super Ljava/lang/Object;
.source "FiRaCommand.java"


# static fields
.field public static final FIRA_PROPRIETARY_COMMAND_TEMP_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 36
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    const/16 v1, 0x71

    invoke-direct {v0, v1}, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;-><init>(B)V

    sput-object v0, Lcom/android/server/uwb/secure/csml/FiRaCommand;->FIRA_PROPRIETARY_COMMAND_TEMP_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    return-void
.end method

.method protected constructor <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private buildPayload(Ljava/util/List;)[B
    .registers 5

    .line 68
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_a

    .line 69
    new-array p0, v0, [B

    return-object p0

    .line 71
    :cond_a
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 72
    new-instance v1, Ljava/io/DataOutputStream;

    invoke-direct {v1, p0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 74
    :try_start_14
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_18
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    .line 75
    invoke-virtual {v2}, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->toBytes()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->write([B)V

    goto :goto_18

    .line 78
    :cond_2c
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->flush()V
    :try_end_2f
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_2f} :catch_34

    .line 82
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    .line 80
    :catch_34
    new-array p0, v0, [B

    return-object p0
.end method


# virtual methods
.method protected getCla()B
    .registers 1

    .line 0
    const/16 p0, -0x80

    return p0
.end method

.method public getCommandApdu()Lcom/android/server/uwb/secure/iso7816/CommandApdu;
    .registers 5

    .line 90
    invoke-virtual {p0}, Lcom/android/server/uwb/secure/csml/FiRaCommand;->getCla()B

    move-result v0

    invoke-virtual {p0}, Lcom/android/server/uwb/secure/csml/FiRaCommand;->getIns()B

    move-result v1

    invoke-virtual {p0}, Lcom/android/server/uwb/secure/csml/FiRaCommand;->getP1()B

    move-result v2

    invoke-virtual {p0}, Lcom/android/server/uwb/secure/csml/FiRaCommand;->getP2()B

    move-result v3

    invoke-static {v0, v1, v2, v3}, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->builder(IIII)Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;

    move-result-object v0

    .line 91
    invoke-virtual {p0}, Lcom/android/server/uwb/secure/csml/FiRaCommand;->getTlvPayload()Ljava/util/List;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/uwb/secure/csml/FiRaCommand;->buildPayload(Ljava/util/List;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->setCdata([B)Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;

    move-result-object v0

    .line 92
    invoke-virtual {p0}, Lcom/android/server/uwb/secure/csml/FiRaCommand;->getLe()B

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->setLe(I)Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;

    move-result-object v0

    .line 93
    invoke-virtual {p0}, Lcom/android/server/uwb/secure/csml/FiRaCommand;->getExpectedSw()[Lcom/android/server/uwb/secure/iso7816/StatusWord;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->setExpected([Lcom/android/server/uwb/secure/iso7816/StatusWord;)Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;

    move-result-object p0

    .line 94
    invoke-virtual {p0}, Lcom/android/server/uwb/secure/iso7816/CommandApdu$Builder;->build()Lcom/android/server/uwb/secure/iso7816/CommandApdu;

    move-result-object p0

    return-object p0
.end method

.method protected abstract getExpectedSw()[Lcom/android/server/uwb/secure/iso7816/StatusWord;
.end method

.method protected abstract getIns()B
.end method

.method protected getLe()B
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method protected getP1()B
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method protected getP2()B
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method protected abstract getTlvPayload()Ljava/util/List;
.end method
