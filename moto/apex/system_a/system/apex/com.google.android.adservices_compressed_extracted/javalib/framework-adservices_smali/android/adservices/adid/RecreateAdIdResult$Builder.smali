.class public final Landroid/adservices/adid/RecreateAdIdResult$Builder;
.super Ljava/lang/Object;
.source "RecreateAdIdResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/adservices/adid/RecreateAdIdResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mAdId:Ljava/lang/String;

.field private blacklist mErrorMessage:Ljava/lang/String;

.field private blacklist mLimitAdTrackingEnabled:Z

.field private blacklist mStatusCode:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 156
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 157
    const-string v0, ""

    iput-object v0, p0, Landroid/adservices/adid/RecreateAdIdResult$Builder;->mAdId:Ljava/lang/String;

    .line 158
    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/adservices/adid/RecreateAdIdResult;
    .registers 7

    .line 192
    new-instance v0, Landroid/adservices/adid/RecreateAdIdResult;

    iget v1, p0, Landroid/adservices/adid/RecreateAdIdResult$Builder;->mStatusCode:I

    iget-object v2, p0, Landroid/adservices/adid/RecreateAdIdResult$Builder;->mErrorMessage:Ljava/lang/String;

    iget-object v3, p0, Landroid/adservices/adid/RecreateAdIdResult$Builder;->mAdId:Ljava/lang/String;

    iget-boolean v4, p0, Landroid/adservices/adid/RecreateAdIdResult$Builder;->mLimitAdTrackingEnabled:Z

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Landroid/adservices/adid/RecreateAdIdResult;-><init>(ILjava/lang/String;Ljava/lang/String;ZLandroid/adservices/adid/RecreateAdIdResult-IA;)V

    return-object v0
.end method

.method public blacklist setAdId(Ljava/lang/String;)Landroid/adservices/adid/RecreateAdIdResult$Builder;
    .registers 2
    .param p1, "adId"    # Ljava/lang/String;

    .line 177
    iput-object p1, p0, Landroid/adservices/adid/RecreateAdIdResult$Builder;->mAdId:Ljava/lang/String;

    .line 178
    return-object p0
.end method

.method public blacklist setErrorMessage(Ljava/lang/String;)Landroid/adservices/adid/RecreateAdIdResult$Builder;
    .registers 2
    .param p1, "errorMessage"    # Ljava/lang/String;

    .line 170
    iput-object p1, p0, Landroid/adservices/adid/RecreateAdIdResult$Builder;->mErrorMessage:Ljava/lang/String;

    .line 171
    return-object p0
.end method

.method public blacklist setLatEnabled(Z)Landroid/adservices/adid/RecreateAdIdResult$Builder;
    .registers 2
    .param p1, "isLimitAdTrackingEnabled"    # Z

    .line 184
    iput-boolean p1, p0, Landroid/adservices/adid/RecreateAdIdResult$Builder;->mLimitAdTrackingEnabled:Z

    .line 185
    return-object p0
.end method

.method public blacklist setStatusCode(I)Landroid/adservices/adid/RecreateAdIdResult$Builder;
    .registers 2
    .param p1, "statusCode"    # I

    .line 163
    iput p1, p0, Landroid/adservices/adid/RecreateAdIdResult$Builder;->mStatusCode:I

    .line 164
    return-object p0
.end method
