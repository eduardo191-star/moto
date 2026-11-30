.class public Lcom/android/server/uwb/secure/csml/DispatchCommand;
.super Lcom/android/server/uwb/secure/csml/FiRaCommand;
.source "DispatchCommand.java"


# static fields
.field private static final DISPATCH_DATA_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;


# instance fields
.field private final mDispatchData:[B


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 32
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    const/16 v1, -0x7f

    invoke-direct {v0, v1}, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;-><init>(B)V

    sput-object v0, Lcom/android/server/uwb/secure/csml/DispatchCommand;->DISPATCH_DATA_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    return-void
.end method

.method private constructor <init>([B)V
    .registers 2

    .line 38
    invoke-direct {p0}, Lcom/android/server/uwb/secure/csml/FiRaCommand;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/DispatchCommand;->mDispatchData:[B

    return-void
.end method

.method public static build([B)Lcom/android/server/uwb/secure/csml/DispatchCommand;
    .registers 2

    .line 70
    new-instance v0, Lcom/android/server/uwb/secure/csml/DispatchCommand;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/secure/csml/DispatchCommand;-><init>([B)V

    return-object v0
.end method


# virtual methods
.method protected getExpectedSw()[Lcom/android/server/uwb/secure/iso7816/StatusWord;
    .registers 4

    .line 50
    sget-object p0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_NO_ERROR:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    sget-object v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_CONDITIONS_NOT_SATISFIED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    sget-object v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_FUNCTION_NOT_SUPPORTED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    sget-object v2, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_INCORRECT_P1P2:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    filled-new-array {p0, v0, v1, v2}, [Lcom/android/server/uwb/secure/iso7816/StatusWord;

    move-result-object p0

    return-object p0
.end method

.method protected getIns()B
    .registers 1

    .line 0
    const/16 p0, -0x3e

    return p0
.end method

.method protected getTlvPayload()Ljava/util/List;
    .registers 5

    .line 60
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    sget-object v1, Lcom/android/server/uwb/secure/csml/FiRaCommand;->FIRA_PROPRIETARY_COMMAND_TEMP_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    new-instance v2, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    sget-object v3, Lcom/android/server/uwb/secure/csml/DispatchCommand;->DISPATCH_DATA_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/DispatchCommand;->mDispatchData:[B

    invoke-direct {v2, v3, p0}, Lcom/android/server/uwb/secure/iso7816/TlvDatum;-><init>(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;[B)V

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/secure/iso7816/TlvDatum;-><init>(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;Lcom/android/server/uwb/secure/iso7816/TlvDatum;)V

    filled-new-array {v0}, [Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
