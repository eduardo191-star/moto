.class public Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureData;
.super Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageData;
.source "FingerprintEngineering.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fingerprints/extension/engineering/FingerprintEngineering;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "CaptureData"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fingerprints/extension/engineering/FingerprintEngineering;


# direct methods
.method private constructor <init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;Lcom/fingerprints/extension/stream/ImageCaptureDataStream;)V
    .registers 4
    .param p1, "this$0"    # Lcom/fingerprints/extension/engineering/FingerprintEngineering;
    .param p2, "imageCaptureDataStream"    # Lcom/fingerprints/extension/stream/ImageCaptureDataStream;

    .line 191
    iput-object p1, p0, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureData;->this$0:Lcom/fingerprints/extension/engineering/FingerprintEngineering;

    .line 192
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$ImageData;-><init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;Lcom/fingerprints/extension/stream/ImageCaptureDataStream;Lcom/fingerprints/extension/engineering/FingerprintEngineering$1;)V

    .line 193
    return-void
.end method

.method synthetic constructor <init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;Lcom/fingerprints/extension/stream/ImageCaptureDataStream;Lcom/fingerprints/extension/engineering/FingerprintEngineering$1;)V
    .registers 4
    .param p1, "x0"    # Lcom/fingerprints/extension/engineering/FingerprintEngineering;
    .param p2, "x1"    # Lcom/fingerprints/extension/stream/ImageCaptureDataStream;
    .param p3, "x2"    # Lcom/fingerprints/extension/engineering/FingerprintEngineering$1;

    .line 190
    invoke-direct {p0, p1, p2}, Lcom/fingerprints/extension/engineering/FingerprintEngineering$CaptureData;-><init>(Lcom/fingerprints/extension/engineering/FingerprintEngineering;Lcom/fingerprints/extension/stream/ImageCaptureDataStream;)V

    return-void
.end method
