.class public Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;
.super Ljava/lang/Exception;
.source "ServiceEntitlementException.java"


# instance fields
.field private final mError:I

.field private final mHttpStatus:I

.field private final mRetryAfter:Ljava/lang/String;


# direct methods
.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 128
    invoke-direct {p0, p4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 129
    iput p1, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;->mError:I

    .line 130
    iput p2, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;->mHttpStatus:I

    .line 131
    iput-object p3, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;->mRetryAfter:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 6

    .line 144
    invoke-direct {p0, p4, p5}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 145
    iput p1, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;->mError:I

    .line 146
    iput p2, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;->mHttpStatus:I

    .line 147
    iput-object p3, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;->mRetryAfter:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .registers 5

    const/4 v0, 0x0

    .line 119
    const-string v1, ""

    invoke-direct {p0, p1, v0, v1, p2}, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/Throwable;)V
    .registers 10

    const/4 v2, 0x0

    .line 135
    const-string v3, ""

    move-object v0, p0

    move v1, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
