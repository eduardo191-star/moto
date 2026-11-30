.class public final Landroid/adservices/common/AdServicesUserChoicesResponse$Builder;
.super Ljava/lang/Object;
.source "AdServicesUserChoicesResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/adservices/common/AdServicesUserChoicesResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mErrorMessage:Ljava/lang/String;

.field private blacklist mStatusCode:I

.field private blacklist mUserChoices:Landroid/util/SparseIntArray;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 131
    const/4 v0, -0x1

    iput v0, p0, Landroid/adservices/common/AdServicesUserChoicesResponse$Builder;->mStatusCode:I

    .line 137
    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/adservices/common/AdServicesUserChoicesResponse;
    .registers 6

    .line 170
    iget v0, p0, Landroid/adservices/common/AdServicesUserChoicesResponse$Builder;->mStatusCode:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    const-string v1, "Status code has not been set!"

    invoke-static {v0, v1}, Lcom/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 174
    new-instance v0, Landroid/adservices/common/AdServicesUserChoicesResponse;

    iget v1, p0, Landroid/adservices/common/AdServicesUserChoicesResponse$Builder;->mStatusCode:I

    iget-object v2, p0, Landroid/adservices/common/AdServicesUserChoicesResponse$Builder;->mErrorMessage:Ljava/lang/String;

    iget-object v3, p0, Landroid/adservices/common/AdServicesUserChoicesResponse$Builder;->mUserChoices:Landroid/util/SparseIntArray;

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/adservices/common/AdServicesUserChoicesResponse;-><init>(ILjava/lang/String;Landroid/util/SparseIntArray;Landroid/adservices/common/AdServicesUserChoicesResponse-IA;)V

    return-object v0
.end method

.method public blacklist setErrorMessage(Ljava/lang/String;)Landroid/adservices/common/AdServicesUserChoicesResponse$Builder;
    .registers 2
    .param p1, "errorMessage"    # Ljava/lang/String;

    .line 150
    iput-object p1, p0, Landroid/adservices/common/AdServicesUserChoicesResponse$Builder;->mErrorMessage:Ljava/lang/String;

    .line 151
    return-object p0
.end method

.method public blacklist setStatusCode(I)Landroid/adservices/common/AdServicesUserChoicesResponse$Builder;
    .registers 2
    .param p1, "statusCode"    # I

    .line 142
    iput p1, p0, Landroid/adservices/common/AdServicesUserChoicesResponse$Builder;->mStatusCode:I

    .line 143
    return-object p0
.end method

.method public blacklist setUserChoices(Landroid/util/SparseIntArray;)Landroid/adservices/common/AdServicesUserChoicesResponse$Builder;
    .registers 2
    .param p1, "userChoices"    # Landroid/util/SparseIntArray;

    .line 158
    iput-object p1, p0, Landroid/adservices/common/AdServicesUserChoicesResponse$Builder;->mUserChoices:Landroid/util/SparseIntArray;

    .line 159
    return-object p0
.end method
