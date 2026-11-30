.class public final Landroid/adservices/common/AdServicesModuleStatesResponse$Builder;
.super Ljava/lang/Object;
.source "AdServicesModuleStatesResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/adservices/common/AdServicesModuleStatesResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mErrorMessage:Ljava/lang/String;

.field private blacklist mModuleStates:Landroid/util/SparseIntArray;

.field private blacklist mStatusCode:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 133
    const/4 v0, -0x1

    iput v0, p0, Landroid/adservices/common/AdServicesModuleStatesResponse$Builder;->mStatusCode:I

    .line 139
    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/adservices/common/AdServicesModuleStatesResponse;
    .registers 6

    .line 172
    iget v0, p0, Landroid/adservices/common/AdServicesModuleStatesResponse$Builder;->mStatusCode:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    const-string v1, "Status code has not been set!"

    invoke-static {v0, v1}, Lcom/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 176
    new-instance v0, Landroid/adservices/common/AdServicesModuleStatesResponse;

    iget v1, p0, Landroid/adservices/common/AdServicesModuleStatesResponse$Builder;->mStatusCode:I

    iget-object v2, p0, Landroid/adservices/common/AdServicesModuleStatesResponse$Builder;->mErrorMessage:Ljava/lang/String;

    iget-object v3, p0, Landroid/adservices/common/AdServicesModuleStatesResponse$Builder;->mModuleStates:Landroid/util/SparseIntArray;

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/adservices/common/AdServicesModuleStatesResponse;-><init>(ILjava/lang/String;Landroid/util/SparseIntArray;Landroid/adservices/common/AdServicesModuleStatesResponse-IA;)V

    return-object v0
.end method

.method public blacklist setErrorMessage(Ljava/lang/String;)Landroid/adservices/common/AdServicesModuleStatesResponse$Builder;
    .registers 2
    .param p1, "errorMessage"    # Ljava/lang/String;

    .line 152
    iput-object p1, p0, Landroid/adservices/common/AdServicesModuleStatesResponse$Builder;->mErrorMessage:Ljava/lang/String;

    .line 153
    return-object p0
.end method

.method public blacklist setModuleStates(Landroid/util/SparseIntArray;)Landroid/adservices/common/AdServicesModuleStatesResponse$Builder;
    .registers 2
    .param p1, "moduleStates"    # Landroid/util/SparseIntArray;

    .line 160
    iput-object p1, p0, Landroid/adservices/common/AdServicesModuleStatesResponse$Builder;->mModuleStates:Landroid/util/SparseIntArray;

    .line 161
    return-object p0
.end method

.method public blacklist setStatusCode(I)Landroid/adservices/common/AdServicesModuleStatesResponse$Builder;
    .registers 2
    .param p1, "statusCode"    # I

    .line 144
    iput p1, p0, Landroid/adservices/common/AdServicesModuleStatesResponse$Builder;->mStatusCode:I

    .line 145
    return-object p0
.end method
