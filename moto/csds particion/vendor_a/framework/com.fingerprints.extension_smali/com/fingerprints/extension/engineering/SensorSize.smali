.class public Lcom/fingerprints/extension/engineering/SensorSize;
.super Ljava/lang/Object;
.source "SensorSize.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SensorSize"


# instance fields
.field public mHeight:I

.field private mLogger:Lcom/fingerprints/extension/util/Logger;

.field public mWidth:I


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/fingerprints/extension/util/Logger;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/fingerprints/extension/engineering/SensorSize;->mLogger:Lcom/fingerprints/extension/util/Logger;

    .line 21
    const/4 v0, 0x0

    iput v0, p0, Lcom/fingerprints/extension/engineering/SensorSize;->mWidth:I

    .line 22
    iput v0, p0, Lcom/fingerprints/extension/engineering/SensorSize;->mHeight:I

    .line 23
    return-void
.end method

.method public constructor <init>(II)V
    .registers 5
    .param p1, "width"    # I
    .param p2, "height"    # I

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/fingerprints/extension/util/Logger;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/fingerprints/extension/engineering/SensorSize;->mLogger:Lcom/fingerprints/extension/util/Logger;

    .line 26
    iput p2, p0, Lcom/fingerprints/extension/engineering/SensorSize;->mHeight:I

    .line 27
    iput p1, p0, Lcom/fingerprints/extension/engineering/SensorSize;->mWidth:I

    .line 28
    return-void
.end method


# virtual methods
.method public print()V
    .registers 4

    .line 31
    iget-object v0, p0, Lcom/fingerprints/extension/engineering/SensorSize;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mWidth: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/fingerprints/extension/engineering/SensorSize;->mWidth:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mHeight: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/fingerprints/extension/engineering/SensorSize;->mHeight:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 33
    return-void
.end method
