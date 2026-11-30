.class public Lcom/android/server/uwb/secure/csml/SwapOutAdfCommand;
.super Lcom/android/server/uwb/secure/csml/FiRaCommand;
.source "SwapOutAdfCommand.java"


# static fields
.field private static final SLOT_IDENTIFIER_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;


# instance fields
.field private final mSlotIdentifier:[B


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 33
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;-><init>(B)V

    sput-object v0, Lcom/android/server/uwb/secure/csml/SwapOutAdfCommand;->SLOT_IDENTIFIER_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    return-void
.end method

.method private constructor <init>([B)V
    .registers 2

    .line 40
    invoke-direct {p0}, Lcom/android/server/uwb/secure/csml/FiRaCommand;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/SwapOutAdfCommand;->mSlotIdentifier:[B

    return-void
.end method

.method public static build([B)Lcom/android/server/uwb/secure/csml/SwapOutAdfCommand;
    .registers 2

    .line 78
    new-instance v0, Lcom/android/server/uwb/secure/csml/SwapOutAdfCommand;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/secure/csml/SwapOutAdfCommand;-><init>([B)V

    return-object v0
.end method


# virtual methods
.method protected getExpectedSw()[Lcom/android/server/uwb/secure/iso7816/StatusWord;
    .registers 7

    .line 58
    sget-object v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_NO_ERROR:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    sget-object v1, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_WRONG_LENGTH:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    sget-object v2, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_CONDITIONS_NOT_SATISFIED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    sget-object v3, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_FILE_NOT_FOUND:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    sget-object v4, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_NOT_ENOUGH_MEMORY:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    sget-object v5, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_INCORRECT_P1P2:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    filled-new-array/range {v0 .. v5}, [Lcom/android/server/uwb/secure/iso7816/StatusWord;

    move-result-object p0

    return-object p0
.end method

.method protected getIns()B
    .registers 1

    .line 0
    const/16 p0, 0x40

    return p0
.end method

.method protected getP1()B
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method protected getTlvPayload()Ljava/util/List;
    .registers 3

    .line 70
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    sget-object v1, Lcom/android/server/uwb/secure/csml/SwapOutAdfCommand;->SLOT_IDENTIFIER_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/SwapOutAdfCommand;->mSlotIdentifier:[B

    invoke-direct {v0, v1, p0}, Lcom/android/server/uwb/secure/iso7816/TlvDatum;-><init>(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;[B)V

    filled-new-array {v0}, [Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
