.class public Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$VerificationResult;
.super Ljava/lang/Object;
.source "SdkDexVerifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "VerificationResult"
.end annotation


# instance fields
.field private mPassed:Z

.field private mRestrictedUsages:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 2

    .line 389
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p1, :cond_7

    .line 391
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    :cond_7
    iput-object p1, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$VerificationResult;->mRestrictedUsages:Ljava/util/List;

    .line 392
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_11

    const/4 p1, 0x1

    goto :goto_12

    :cond_11
    const/4 p1, 0x0

    :goto_12
    iput-boolean p1, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$VerificationResult;->mPassed:Z

    return-void
.end method


# virtual methods
.method getRestrictedUsages()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 402
    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$VerificationResult;->mRestrictedUsages:Ljava/util/List;

    return-object p0
.end method

.method public hasPassed()Z
    .registers 1

    .line 397
    iget-boolean p0, p0, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier$VerificationResult;->mPassed:Z

    return p0
.end method
