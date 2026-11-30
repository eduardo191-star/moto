.class public Lcom/fingerprints/extension/navigation/NavigationConfig;
.super Ljava/lang/Object;
.source "NavigationConfig.java"


# instance fields
.field public backGroundAlgo:I

.field public doubleClickTimeInterval:I

.field public holdNoImageMinThreshold:I

.field private mLogger:Lcom/fingerprints/extension/util/Logger;

.field private mStream:[B

.field public swipeImageTransMinThreshold:I

.field public tapImageTransMaxThreshold:I

.field public tapNoImageMaxThreshold:I


# direct methods
.method public constructor <init>()V
    .registers 7

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/fingerprints/extension/util/Logger;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->mLogger:Lcom/fingerprints/extension/util/Logger;

    .line 25
    const/16 v0, 0x18

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->mStream:[B

    .line 28
    const-class v0, Lcom/fingerprints/extension/navigation/NavigationConfig;

    invoke-virtual {v0}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_21
    if-ge v3, v1, :cond_34

    aget-object v4, v0, v3

    .line 30
    .local v4, "f":Ljava/lang/reflect/Field;
    :try_start_25
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, p0, v5}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_2c
    .catch Ljava/lang/IllegalAccessException; {:try_start_25 .. :try_end_2c} :catch_2d

    .line 33
    goto :goto_31

    .line 31
    :catch_2d
    move-exception v5

    .line 32
    .local v5, "e":Ljava/lang/IllegalAccessException;
    invoke-virtual {v5}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    .line 28
    .end local v4    # "f":Ljava/lang/reflect/Field;
    .end local v5    # "e":Ljava/lang/IllegalAccessException;
    :goto_31
    add-int/lit8 v3, v3, 0x1

    goto :goto_21

    .line 35
    :cond_34
    return-void
.end method

.method public constructor <init>(Lcom/fingerprints/extension/navigation/NavigationConfig;)V
    .registers 8
    .param p1, "objToCopy"    # Lcom/fingerprints/extension/navigation/NavigationConfig;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/fingerprints/extension/util/Logger;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->mLogger:Lcom/fingerprints/extension/util/Logger;

    .line 25
    const/16 v0, 0x18

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->mStream:[B

    .line 67
    :try_start_18
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_22
    if-ge v2, v1, :cond_3c

    aget-object v3, v0, v2

    .line 68
    .local v3, "fromField":Ljava/lang/reflect/Field;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 69
    .local v4, "toField":Ljava/lang/reflect/Field;
    invoke-virtual {v3, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, p0, v5}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_39
    .catch Ljava/lang/NoSuchFieldException; {:try_start_18 .. :try_end_39} :catch_3e
    .catch Ljava/lang/IllegalAccessException; {:try_start_18 .. :try_end_39} :catch_3e

    .line 67
    .end local v3    # "fromField":Ljava/lang/reflect/Field;
    .end local v4    # "toField":Ljava/lang/reflect/Field;
    add-int/lit8 v2, v2, 0x1

    goto :goto_22

    .line 74
    :cond_3c
    nop

    .line 75
    return-void

    .line 71
    :catch_3e
    move-exception v0

    .line 72
    .local v0, "e":Ljava/lang/ReflectiveOperationException;
    invoke-virtual {v0}, Ljava/lang/ReflectiveOperationException;->printStackTrace()V

    .line 73
    new-instance v1, Ljava/lang/IllegalAccessException;

    invoke-virtual {v0}, Ljava/lang/ReflectiveOperationException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalAccessException;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public getStream()[B
    .registers 2

    .line 38
    iget-object v0, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->mStream:[B

    return-object v0
.end method

.method public print()V
    .registers 8

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 79
    .local v0, "stringBuilder":Ljava/lang/StringBuilder;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_f
    if-ge v3, v2, :cond_3d

    aget-object v4, v1, v3

    .line 81
    .local v4, "f":Ljava/lang/reflect/Field;
    :try_start_13
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ": "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_35
    .catch Ljava/lang/IllegalAccessException; {:try_start_13 .. :try_end_35} :catch_36

    .line 84
    goto :goto_3a

    .line 82
    :catch_36
    move-exception v5

    .line 83
    .local v5, "e":Ljava/lang/IllegalAccessException;
    invoke-virtual {v5}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    .line 79
    .end local v4    # "f":Ljava/lang/reflect/Field;
    .end local v5    # "e":Ljava/lang/IllegalAccessException;
    :goto_3a
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    .line 86
    :cond_3d
    iget-object v1, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/fingerprints/extension/util/Logger;->d(Ljava/lang/String;)V

    .line 87
    return-void
.end method

.method public streamTo([B)I
    .registers 5
    .param p1, "s"    # [B

    .line 54
    const/4 v0, 0x0

    .local v0, "offset":I
    const/4 v1, 0x4

    .line 55
    .local v1, "gap":I
    invoke-static {p1, v0}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    iput v2, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->tapNoImageMaxThreshold:I

    .line 56
    add-int v2, v0, v1

    move v0, v2

    invoke-static {p1, v2}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    iput v2, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->holdNoImageMinThreshold:I

    .line 57
    add-int v2, v0, v1

    move v0, v2

    invoke-static {p1, v2}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    iput v2, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->doubleClickTimeInterval:I

    .line 58
    add-int v2, v0, v1

    move v0, v2

    invoke-static {p1, v2}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    iput v2, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->tapImageTransMaxThreshold:I

    .line 59
    add-int v2, v0, v1

    move v0, v2

    invoke-static {p1, v2}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    iput v2, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->swipeImageTransMinThreshold:I

    .line 60
    add-int v2, v0, v1

    move v0, v2

    invoke-static {p1, v2}, Lcom/fingerprints/extension/util/BytesUtil;->toInt([BI)I

    move-result v2

    iput v2, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->backGroundAlgo:I

    .line 62
    const/4 v2, 0x0

    return v2
.end method

.method public toStream()[B
    .registers 7

    .line 42
    const/4 v0, 0x4

    .local v0, "gap":I
    const/4 v1, 0x0

    .line 43
    .local v1, "offset":I
    iget v2, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->tapNoImageMaxThreshold:I

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    iget-object v3, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->mStream:[B

    const/4 v4, 0x0

    invoke-static {v2, v4, v3, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 44
    iget v2, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->holdNoImageMinThreshold:I

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    iget-object v3, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->mStream:[B

    add-int v5, v1, v0

    move v1, v5

    invoke-static {v2, v4, v3, v5, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 45
    iget v2, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->doubleClickTimeInterval:I

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    iget-object v3, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->mStream:[B

    add-int v5, v1, v0

    move v1, v5

    invoke-static {v2, v4, v3, v5, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 46
    iget v2, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->tapImageTransMaxThreshold:I

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    iget-object v3, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->mStream:[B

    add-int v5, v1, v0

    move v1, v5

    invoke-static {v2, v4, v3, v5, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 47
    iget v2, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->swipeImageTransMinThreshold:I

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    iget-object v3, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->mStream:[B

    add-int v5, v1, v0

    move v1, v5

    invoke-static {v2, v4, v3, v5, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 48
    iget v2, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->backGroundAlgo:I

    invoke-static {v2}, Lcom/fingerprints/extension/util/BytesUtil;->intToBytes(I)[B

    move-result-object v2

    iget-object v3, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->mStream:[B

    add-int v5, v1, v0

    move v1, v5

    invoke-static {v2, v4, v3, v5, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 50
    iget-object v2, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->mStream:[B

    return-object v2
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "NavigationConfigStream{tapNoImageMaxThreshold="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->tapNoImageMaxThreshold:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", holdNoImageMinThreshold="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->holdNoImageMinThreshold:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", doubleClickTimeInterval="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->doubleClickTimeInterval:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", tapImageTransMaxThreshold="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->tapImageTransMaxThreshold:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", swipeImageTransMinThreshold="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->swipeImageTransMinThreshold:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", backGroundAlgo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/fingerprints/extension/navigation/NavigationConfig;->backGroundAlgo:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
