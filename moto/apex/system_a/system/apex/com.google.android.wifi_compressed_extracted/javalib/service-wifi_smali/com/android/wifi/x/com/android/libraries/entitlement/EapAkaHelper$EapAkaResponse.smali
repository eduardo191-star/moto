.class public Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper$EapAkaResponse;
.super Ljava/lang/Object;
.source "EapAkaHelper.java"


# instance fields
.field private final mResponse:Ljava/lang/String;

.field private final mSynchronizationFailureResponse:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 125
    iput-object p1, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper$EapAkaResponse;->mResponse:Ljava/lang/String;

    .line 126
    iput-object p2, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper$EapAkaResponse;->mSynchronizationFailureResponse:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper$EapAkaResponse;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public response()Ljava/lang/String;
    .registers 1

    .line 135
    iget-object p0, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper$EapAkaResponse;->mResponse:Ljava/lang/String;

    return-object p0
.end method
