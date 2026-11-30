.class public Lcom/android/server/uwb/secure/csml/GetDoCommand;
.super Lcom/android/server/uwb/secure/csml/FiRaCommand;
.source "GetDoCommand.java"


# instance fields
.field private final mQueryDataObject:Lcom/android/server/uwb/secure/iso7816/TlvDatum;


# direct methods
.method private constructor <init>(Lcom/android/server/uwb/secure/iso7816/TlvDatum;)V
    .registers 2

    .line 35
    invoke-direct {p0}, Lcom/android/server/uwb/secure/csml/FiRaCommand;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/GetDoCommand;->mQueryDataObject:Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    return-void
.end method

.method public static build(Lcom/android/server/uwb/secure/iso7816/TlvDatum;)Lcom/android/server/uwb/secure/csml/GetDoCommand;
    .registers 2

    .line 80
    new-instance v0, Lcom/android/server/uwb/secure/csml/GetDoCommand;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/secure/csml/GetDoCommand;-><init>(Lcom/android/server/uwb/secure/iso7816/TlvDatum;)V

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
    .registers 4

    .line 62
    sget-object p0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_NO_ERROR:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    sget-object v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_SECURITY_STATUS_NOT_SATISFIED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    sget-object v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_WRONG_DATA:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    sget-object v2, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_INCORRECT_P1P2:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    filled-new-array {p0, v0, v1, v2}, [Lcom/android/server/uwb/secure/iso7816/StatusWord;

    move-result-object p0

    return-object p0
.end method

.method protected getIns()B
    .registers 1

    .line 0
    const/16 p0, -0x35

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

    .line 72
    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/GetDoCommand;->mQueryDataObject:Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    filled-new-array {p0}, [Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
