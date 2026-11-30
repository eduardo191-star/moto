.class public Lcom/android/server/uwb/secure/csml/GetDoResponse;
.super Lcom/android/server/uwb/secure/csml/FiRaResponse;
.source "GetDoResponse.java"


# instance fields
.field public final data:Ljava/util/Optional;


# direct methods
.method private constructor <init>(Lcom/android/server/uwb/secure/iso7816/ResponseApdu;)V
    .registers 3

    .line 32
    invoke-virtual {p1}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->getStatusWord()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/csml/FiRaResponse;-><init>(I)V

    .line 34
    invoke-virtual {p0}, Lcom/android/server/uwb/secure/csml/FiRaResponse;->isSuccess()Z

    move-result v0

    if-nez v0, :cond_14

    .line 35
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/GetDoResponse;->data:Ljava/util/Optional;

    return-void

    .line 39
    :cond_14
    invoke-virtual {p1}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->getResponseData()[B

    move-result-object p1

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/GetDoResponse;->data:Ljava/util/Optional;

    return-void
.end method

.method public static fromResponseApdu(Lcom/android/server/uwb/secure/iso7816/ResponseApdu;)Lcom/android/server/uwb/secure/csml/GetDoResponse;
    .registers 2

    .line 46
    new-instance v0, Lcom/android/server/uwb/secure/csml/GetDoResponse;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/secure/csml/GetDoResponse;-><init>(Lcom/android/server/uwb/secure/iso7816/ResponseApdu;)V

    return-object v0
.end method
