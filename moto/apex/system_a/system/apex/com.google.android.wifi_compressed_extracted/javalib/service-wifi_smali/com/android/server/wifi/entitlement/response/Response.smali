.class public abstract Lcom/android/server/wifi/entitlement/response/Response;
.super Ljava/lang/Object;
.source "Response.java"


# static fields
.field static final JSON_KEY_AKA_TOKEN:Ljava/lang/String; = "aka-token"

.field static final JSON_KEY_EAP_AKA_CHALLENGE:Ljava/lang/String; = "aka-challenge"


# instance fields
.field protected mAkaToken:Ljava/lang/String;

.field protected mAuthResponseCode:I

.field protected mEapAkaChallenge:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAuthResponseCode()I
    .registers 1

    .line 54
    iget p0, p0, Lcom/android/server/wifi/entitlement/response/Response;->mAuthResponseCode:I

    return p0
.end method

.method protected parse3gppAuthentication(Lorg/json/JSONObject;)V
    .registers 4

    .line 48
    const-string v0, "response-code"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/entitlement/response/Response;->mAuthResponseCode:I

    .line 49
    const-string v0, "aka-challenge"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/entitlement/response/Response;->mEapAkaChallenge:Ljava/lang/String;

    .line 50
    const-string v0, "aka-token"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/entitlement/response/Response;->mAkaToken:Ljava/lang/String;

    return-void
.end method
