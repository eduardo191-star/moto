.class public Lcom/android/server/uwb/secure/csml/PutDoCommand;
.super Lcom/android/server/uwb/secure/csml/FiRaCommand;
.source "PutDoCommand.java"


# instance fields
.field private final mPuttingDataTlv:Lcom/android/server/uwb/secure/iso7816/TlvDatum;


# direct methods
.method private constructor <init>(Lcom/android/server/uwb/secure/iso7816/TlvDatum;)V
    .registers 2

    .line 37
    invoke-direct {p0}, Lcom/android/server/uwb/secure/csml/FiRaCommand;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/PutDoCommand;->mPuttingDataTlv:Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    return-void
.end method

.method public static build(Lcom/android/server/uwb/secure/iso7816/TlvDatum;)Lcom/android/server/uwb/secure/csml/PutDoCommand;
    .registers 2

    .line 84
    new-instance v0, Lcom/android/server/uwb/secure/csml/PutDoCommand;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/secure/csml/PutDoCommand;-><init>(Lcom/android/server/uwb/secure/iso7816/TlvDatum;)V

    return-object v0
.end method


# virtual methods
.method protected getCla()B
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method protected getExpectedSw()[Lcom/android/server/uwb/secure/iso7816/StatusWord;
    .registers 7

    .line 64
    sget-object v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_NO_ERROR:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    sget-object v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_SECURITY_STATUS_NOT_SATISFIED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    sget-object v2, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_WRONG_DATA:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    sget-object v3, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_NOT_ENOUGH_MEMORY:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    sget-object v4, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_NC_INCONSISTENT_WITH_TLV:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    sget-object v5, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_INCORRECT_P1P2:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    filled-new-array/range {v0 .. v5}, [Lcom/android/server/uwb/secure/iso7816/StatusWord;

    move-result-object p0

    return-object p0
.end method

.method protected getIns()B
    .registers 1

    .line 0
    const/16 p0, -0x25

    return p0
.end method

.method protected getP1()B
    .registers 1

    .line 0
    const/16 p0, 0x3f

    return p0
.end method

.method protected getP2()B
    .registers 1

    .line 0
    const/4 p0, -0x1

    return p0
.end method

.method protected getTlvPayload()Ljava/util/List;
    .registers 1

    .line 76
    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/PutDoCommand;->mPuttingDataTlv:Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    filled-new-array {p0}, [Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
