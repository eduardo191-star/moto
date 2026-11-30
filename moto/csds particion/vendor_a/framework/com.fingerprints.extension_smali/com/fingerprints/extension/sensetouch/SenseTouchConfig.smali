.class public Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;
.super Ljava/lang/Object;
.source "SenseTouchConfig.java"


# instance fields
.field public authButtonTimeout:I

.field public authTriggerOnDown:Z

.field public authTriggerOnUp:Z

.field public ground:I

.field private mLogger:Lcom/fingerprints/extension/util/Logger;

.field public triggerThreshold:I

.field public untriggerThreshold:I

.field public version:I


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/fingerprints/extension/util/Logger;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->mLogger:Lcom/fingerprints/extension/util/Logger;

    .line 25
    const-string v1, "SenseTouchConfig()"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 26
    const/4 v0, 0x0

    iput v0, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->version:I

    .line 27
    iput v0, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->ground:I

    .line 28
    iput v0, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->triggerThreshold:I

    .line 29
    iput v0, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->untriggerThreshold:I

    .line 30
    iput-boolean v0, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->authTriggerOnDown:Z

    .line 31
    iput-boolean v0, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->authTriggerOnUp:Z

    .line 32
    iput v0, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->authButtonTimeout:I

    .line 33
    iget-object v0, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 34
    return-void
.end method

.method public constructor <init>(Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;)V
    .registers 4
    .param p1, "objToCopy"    # Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/fingerprints/extension/util/Logger;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->mLogger:Lcom/fingerprints/extension/util/Logger;

    .line 37
    const-string v1, "SenseTouchConfig(SenseTouchConfig)"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 38
    iget v0, p1, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->version:I

    iput v0, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->version:I

    .line 39
    iget v0, p1, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->ground:I

    iput v0, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->ground:I

    .line 40
    iget v0, p1, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->triggerThreshold:I

    iput v0, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->triggerThreshold:I

    .line 41
    iget v0, p1, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->untriggerThreshold:I

    iput v0, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->untriggerThreshold:I

    .line 42
    iget-boolean v0, p1, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->authTriggerOnDown:Z

    iput-boolean v0, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->authTriggerOnDown:Z

    .line 43
    iget-boolean v0, p1, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->authTriggerOnUp:Z

    iput-boolean v0, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->authTriggerOnUp:Z

    .line 44
    iget v0, p1, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->authButtonTimeout:I

    iput v0, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->authButtonTimeout:I

    .line 45
    iget-object v0, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "SenseTouchConfig()"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 46
    return-void
.end method


# virtual methods
.method public print()V
    .registers 5

    .line 49
    iget-object v0, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->mLogger:Lcom/fingerprints/extension/util/Logger;

    const-string v1, "print()"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 50
    iget-object v0, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->mLogger:Lcom/fingerprints/extension/util/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "version: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->version:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ground: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->ground:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " triggerThreshold: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->triggerThreshold:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " untriggerThreshold: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->untriggerThreshold:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " authTriggerOnDown: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->authTriggerOnDown:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " authTriggerOnUp: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->authTriggerOnUp:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " authButtonTimeout: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->authButtonTimeout:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 57
    iget-object v0, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 58
    return-void
.end method

.method set([B)V
    .registers 7
    .param p1, "buffer"    # [B

    .line 61
    const/4 v0, 0x0

    .local v0, "i":I
    const/4 v1, 0x4

    .line 62
    .local v1, "gap":I
    invoke-static {p1, v0}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    iput v2, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->version:I

    .line 63
    add-int v2, v0, v1

    move v0, v2

    invoke-static {p1, v2}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    iput v2, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->version:I

    .line 64
    add-int v2, v0, v1

    move v0, v2

    invoke-static {p1, v2}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    iput v2, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->ground:I

    .line 65
    add-int v2, v0, v1

    move v0, v2

    invoke-static {p1, v2}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    iput v2, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->triggerThreshold:I

    .line 66
    add-int v2, v0, v1

    move v0, v2

    invoke-static {p1, v2}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    iput v2, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->untriggerThreshold:I

    .line 67
    add-int v2, v0, v1

    move v0, v2

    invoke-static {p1, v2}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v2, v4, :cond_39

    move v2, v4

    goto :goto_3a

    :cond_39
    move v2, v3

    :goto_3a
    iput-boolean v2, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->authTriggerOnDown:Z

    .line 68
    add-int v2, v0, v1

    move v0, v2

    invoke-static {p1, v2}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    if-ne v2, v4, :cond_46

    move v3, v4

    :cond_46
    iput-boolean v3, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->authTriggerOnUp:Z

    .line 69
    add-int v2, v0, v1

    move v0, v2

    invoke-static {p1, v2}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    iput v2, p0, Lcom/fingerprints/extension/sensetouch/SenseTouchConfig;->authButtonTimeout:I

    .line 70
    return-void
.end method
