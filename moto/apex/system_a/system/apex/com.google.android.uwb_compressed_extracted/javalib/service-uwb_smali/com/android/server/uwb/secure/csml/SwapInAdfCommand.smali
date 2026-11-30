.class public Lcom/android/server/uwb/secure/csml/SwapInAdfCommand;
.super Lcom/android/server/uwb/secure/csml/FiRaCommand;
.source "SwapInAdfCommand.java"


# static fields
.field private static final SECURE_BLOB_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

.field private static final UWB_CONTROLEE_INFO_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;


# instance fields
.field private final mOid:Lcom/android/server/uwb/util/ObjectIdentifier;

.field private final mSecureBlob:[B

.field private final mUwbControleeInfo:[B


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 33
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    const/16 v1, -0x21

    const/16 v2, 0x51

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;-><init>(BB)V

    sput-object v0, Lcom/android/server/uwb/secure/csml/SwapInAdfCommand;->SECURE_BLOB_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    .line 34
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    const/16 v1, -0x41

    const/16 v2, 0x70

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;-><init>(BB)V

    sput-object v0, Lcom/android/server/uwb/secure/csml/SwapInAdfCommand;->UWB_CONTROLEE_INFO_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    return-void
.end method

.method private constructor <init>([BLcom/android/server/uwb/util/ObjectIdentifier;[B)V
    .registers 4

    .line 48
    invoke-direct {p0}, Lcom/android/server/uwb/secure/csml/FiRaCommand;-><init>()V

    .line 49
    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/SwapInAdfCommand;->mSecureBlob:[B

    .line 50
    iput-object p2, p0, Lcom/android/server/uwb/secure/csml/SwapInAdfCommand;->mOid:Lcom/android/server/uwb/util/ObjectIdentifier;

    .line 51
    iput-object p3, p0, Lcom/android/server/uwb/secure/csml/SwapInAdfCommand;->mUwbControleeInfo:[B

    return-void
.end method

.method public static build([BLcom/android/server/uwb/util/ObjectIdentifier;[B)Lcom/android/server/uwb/secure/csml/SwapInAdfCommand;
    .registers 4

    .line 91
    new-instance v0, Lcom/android/server/uwb/secure/csml/SwapInAdfCommand;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/uwb/secure/csml/SwapInAdfCommand;-><init>([BLcom/android/server/uwb/util/ObjectIdentifier;[B)V

    return-object v0
.end method


# virtual methods
.method protected getExpectedSw()[Lcom/android/server/uwb/secure/iso7816/StatusWord;
    .registers 7

    .line 68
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
    const/4 p0, 0x0

    return p0
.end method

.method protected getTlvPayload()Ljava/util/List;
    .registers 5

    .line 80
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    sget-object v1, Lcom/android/server/uwb/secure/csml/SwapInAdfCommand;->SECURE_BLOB_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    iget-object v2, p0, Lcom/android/server/uwb/secure/csml/SwapInAdfCommand;->mSecureBlob:[B

    invoke-direct {v0, v1, v2}, Lcom/android/server/uwb/secure/iso7816/TlvDatum;-><init>(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;[B)V

    iget-object v1, p0, Lcom/android/server/uwb/secure/csml/SwapInAdfCommand;->mOid:Lcom/android/server/uwb/util/ObjectIdentifier;

    .line 81
    invoke-static {v1}, Lcom/android/server/uwb/secure/csml/CsmlUtil;->encodeObjectIdentifierAsTlv(Lcom/android/server/uwb/util/ObjectIdentifier;)Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    move-result-object v1

    new-instance v2, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    sget-object v3, Lcom/android/server/uwb/secure/csml/SwapInAdfCommand;->UWB_CONTROLEE_INFO_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/SwapInAdfCommand;->mUwbControleeInfo:[B

    invoke-direct {v2, v3, p0}, Lcom/android/server/uwb/secure/iso7816/TlvDatum;-><init>(Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;[B)V

    filled-new-array {v0, v1, v2}, [Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    move-result-object p0

    .line 80
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
