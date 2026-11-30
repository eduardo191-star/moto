.class public Lcom/android/server/uwb/secure/csml/SwapInAdfResponse;
.super Lcom/android/server/uwb/secure/csml/FiRaResponse;
.source "SwapInAdfResponse.java"


# static fields
.field static final SLOT_IDENTIFIER_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;


# instance fields
.field public final slotIdentifier:Ljava/util/Optional;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 36
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;-><init>(B)V

    sput-object v0, Lcom/android/server/uwb/secure/csml/SwapInAdfResponse;->SLOT_IDENTIFIER_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    return-void
.end method

.method private constructor <init>(Lcom/android/server/uwb/secure/iso7816/ResponseApdu;)V
    .registers 3

    .line 42
    invoke-virtual {p1}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->getStatusWord()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/csml/FiRaResponse;-><init>(I)V

    .line 44
    invoke-virtual {p0}, Lcom/android/server/uwb/secure/csml/FiRaResponse;->isSuccess()Z

    move-result v0

    if-nez v0, :cond_14

    .line 45
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/SwapInAdfResponse;->slotIdentifier:Ljava/util/Optional;

    return-void

    .line 49
    :cond_14
    invoke-static {p1}, Lcom/android/server/uwb/secure/iso7816/TlvParser;->parseTlvs(Lcom/android/server/uwb/secure/iso7816/ResponseApdu;)Ljava/util/Map;

    move-result-object p1

    .line 50
    sget-object v0, Lcom/android/server/uwb/secure/csml/SwapInAdfResponse;->SLOT_IDENTIFIER_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_38

    .line 51
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_38

    const/4 v0, 0x0

    .line 52
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    iget-object p1, p1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->value:[B

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/SwapInAdfResponse;->slotIdentifier:Ljava/util/Optional;

    return-void

    .line 54
    :cond_38
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/SwapInAdfResponse;->slotIdentifier:Ljava/util/Optional;

    return-void
.end method

.method public static fromResponseApdu(Lcom/android/server/uwb/secure/iso7816/ResponseApdu;)Lcom/android/server/uwb/secure/csml/SwapInAdfResponse;
    .registers 2

    .line 62
    new-instance v0, Lcom/android/server/uwb/secure/csml/SwapInAdfResponse;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/secure/csml/SwapInAdfResponse;-><init>(Lcom/android/server/uwb/secure/iso7816/ResponseApdu;)V

    return-object v0
.end method
