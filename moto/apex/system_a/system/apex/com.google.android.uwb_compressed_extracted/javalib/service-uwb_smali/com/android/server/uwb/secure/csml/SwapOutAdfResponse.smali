.class public Lcom/android/server/uwb/secure/csml/SwapOutAdfResponse;
.super Lcom/android/server/uwb/secure/csml/FiRaResponse;
.source "SwapOutAdfResponse.java"


# direct methods
.method private constructor <init>(Lcom/android/server/uwb/secure/iso7816/ResponseApdu;)V
    .registers 2

    .line 28
    invoke-virtual {p1}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->getStatusWord()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/csml/FiRaResponse;-><init>(I)V

    return-void
.end method

.method public static fromResponseApdu(Lcom/android/server/uwb/secure/iso7816/ResponseApdu;)Lcom/android/server/uwb/secure/csml/SwapOutAdfResponse;
    .registers 2

    .line 35
    new-instance v0, Lcom/android/server/uwb/secure/csml/SwapOutAdfResponse;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/secure/csml/SwapOutAdfResponse;-><init>(Lcom/android/server/uwb/secure/iso7816/ResponseApdu;)V

    return-object v0
.end method
