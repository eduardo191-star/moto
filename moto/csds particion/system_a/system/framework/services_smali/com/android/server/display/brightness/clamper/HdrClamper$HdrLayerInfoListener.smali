.class Lcom/android/server/display/brightness/clamper/HdrClamper$HdrLayerInfoListener;
.super Landroid/view/SurfaceControlHdrLayerInfoListener;
.source "HdrClamper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/display/brightness/clamper/HdrClamper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "HdrLayerInfoListener"
.end annotation


# instance fields
.field private final mHandler:Landroid/os/Handler;

.field private final mHdrListener:Lcom/android/server/display/brightness/clamper/HdrClamper$HdrListener;

.field private mHdrMinPixels:F


# direct methods
.method public static synthetic $r8$lambda$vh6p3ci-h9CymlrGCKRkiEkEXOY(Lcom/android/server/display/brightness/clamper/HdrClamper$HdrLayerInfoListener;III)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/display/brightness/clamper/HdrClamper$HdrLayerInfoListener;->lambda$onHdrInfoChanged$0(III)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmHdrMinPixels(Lcom/android/server/display/brightness/clamper/HdrClamper$HdrLayerInfoListener;)F
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/display/brightness/clamper/HdrClamper$HdrLayerInfoListener;->mHdrMinPixels:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmHdrMinPixels(Lcom/android/server/display/brightness/clamper/HdrClamper$HdrLayerInfoListener;F)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/display/brightness/clamper/HdrClamper$HdrLayerInfoListener;->mHdrMinPixels:F

    return-void
.end method

.method constructor <init>(Lcom/android/server/display/brightness/clamper/HdrClamper$HdrListener;Landroid/os/Handler;)V
    .registers 4
    .param p1, "hdrListener"    # Lcom/android/server/display/brightness/clamper/HdrClamper$HdrListener;
    .param p2, "handler"    # Landroid/os/Handler;

    .line 258
    invoke-direct {p0}, Landroid/view/SurfaceControlHdrLayerInfoListener;-><init>()V

    .line 256
    const v0, 0x7f7fffff    # Float.MAX_VALUE

    iput v0, p0, Lcom/android/server/display/brightness/clamper/HdrClamper$HdrLayerInfoListener;->mHdrMinPixels:F

    .line 259
    iput-object p1, p0, Lcom/android/server/display/brightness/clamper/HdrClamper$HdrLayerInfoListener;->mHdrListener:Lcom/android/server/display/brightness/clamper/HdrClamper$HdrListener;

    .line 260
    iput-object p2, p0, Lcom/android/server/display/brightness/clamper/HdrClamper$HdrLayerInfoListener;->mHandler:Landroid/os/Handler;

    .line 261
    return-void
.end method

.method private synthetic lambda$onHdrInfoChanged$0(III)V
    .registers 7
    .param p1, "numberOfHdrLayers"    # I
    .param p2, "maxW"    # I
    .param p3, "maxH"    # I

    .line 267
    iget-object v0, p0, Lcom/android/server/display/brightness/clamper/HdrClamper$HdrLayerInfoListener;->mHdrListener:Lcom/android/server/display/brightness/clamper/HdrClamper$HdrListener;

    if-lez p1, :cond_f

    mul-int v1, p2, p3

    int-to-float v1, v1

    iget v2, p0, Lcom/android/server/display/brightness/clamper/HdrClamper$HdrLayerInfoListener;->mHdrMinPixels:F

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_f

    const/4 v1, 0x1

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    :goto_10
    invoke-interface {v0, v1}, Lcom/android/server/display/brightness/clamper/HdrClamper$HdrListener;->onHdrVisible(Z)V

    return-void
.end method


# virtual methods
.method public onHdrInfoChanged(Landroid/os/IBinder;IIIIF)V
    .registers 9
    .param p1, "displayToken"    # Landroid/os/IBinder;
    .param p2, "numberOfHdrLayers"    # I
    .param p3, "maxW"    # I
    .param p4, "maxH"    # I
    .param p5, "flags"    # I
    .param p6, "maxDesiredHdrSdrRatio"    # F

    .line 266
    iget-object v0, p0, Lcom/android/server/display/brightness/clamper/HdrClamper$HdrLayerInfoListener;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/display/brightness/clamper/HdrClamper$HdrLayerInfoListener$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2, p3, p4}, Lcom/android/server/display/brightness/clamper/HdrClamper$HdrLayerInfoListener$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/display/brightness/clamper/HdrClamper$HdrLayerInfoListener;III)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 269
    return-void
.end method
