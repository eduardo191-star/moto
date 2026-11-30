.class public Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageCaptureResult;
.super Lcom/fingerprints/extension/util/FpcError;
.source "FingerprintEngineering.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fingerprints/extension/engineering/FingerprintEngineering;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ImageCaptureResult"
.end annotation


# instance fields
.field private final mCacResult:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

.field final synthetic this$0:Lcom/fingerprints/extension/engineering/FingerprintEngineering;


# direct methods
.method public constructor <init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;II)V
    .registers 5
    .param p1, "this$0"    # Lcom/fingerprints/extension/engineering/FingerprintEngineering;
    .param p2, "imageCaptureResult"    # I
    .param p3, "cacResult"    # I

    .line 135
    iput-object p1, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageCaptureResult;->this$0:Lcom/fingerprints/extension/engineering/FingerprintEngineering;

    .line 136
    invoke-direct {p0, p2}, Lcom/fingerprints/extension/util/FpcError;-><init>(I)V

    .line 137
    invoke-static {p3}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;->fromInteger(I)Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    move-result-object v0

    iput-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageCaptureResult;->mCacResult:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    .line 138
    return-void
.end method


# virtual methods
.method public getCacResult()Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;
    .registers 2

    .line 141
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageCaptureResult;->mCacResult:Lcom/fingerprints/extension/engineering/FingerprintEngineering$CacResult;

    return-object v0
.end method

.method public isImageCaptured()Z
    .registers 3

    .line 145
    invoke-virtual {p0}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageCaptureResult;->getExternalEnum()Lcom/fingerprints/extension/util/FpcError$Error;

    move-result-object v0

    sget-object v1, Lcom/fingerprints/extension/util/FpcError$Error;->FPC_ERROR_NONE:Lcom/fingerprints/extension/util/FpcError$Error;

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method
