.class public Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper;
.super Ljava/lang/Object;
.source "EapAkaHelper.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mSimSubscriptionId:I


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .registers 3

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper;->mContext:Landroid/content/Context;

    .line 42
    iput p2, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper;->mSimSubscriptionId:I

    return-void
.end method

.method public static getInstance(Landroid/content/Context;I)Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper;
    .registers 3

    .line 56
    new-instance v0, Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper;

    invoke-direct {v0, p0, p1}, Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method


# virtual methods
.method public getEapAkaResponse(Ljava/lang/String;)Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper$EapAkaResponse;
    .registers 5

    const/4 v0, 0x0

    .line 103
    :try_start_1
    invoke-static {p1}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaChallenge;->parseEapAkaChallenge(Ljava/lang/String;)Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaChallenge;

    move-result-object p1

    .line 104
    iget-object v1, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper;->mContext:Landroid/content/Context;

    iget p0, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper;->mSimSubscriptionId:I

    const-string v2, "nai.epc"

    .line 105
    invoke-static {v1, p0, p1, v2}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaResponse;->respondToEapAkaChallenge(Landroid/content/Context;ILcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaChallenge;Ljava/lang/String;)Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaResponse;

    move-result-object p0

    .line 107
    new-instance p1, Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper$EapAkaResponse;

    .line 108
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaResponse;->response()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/EapAkaResponse;->synchronizationFailureResponse()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, v1, p0, v0}, Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper$EapAkaResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper-IA;)V
    :try_end_1c
    .catch Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException; {:try_start_1 .. :try_end_1c} :catch_1d

    return-object p1

    :catch_1d
    move-exception p0

    .line 110
    const-string p1, "ServiceEntitlement"

    const-string v1, "Failed to generate EAP-AKA response"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method
