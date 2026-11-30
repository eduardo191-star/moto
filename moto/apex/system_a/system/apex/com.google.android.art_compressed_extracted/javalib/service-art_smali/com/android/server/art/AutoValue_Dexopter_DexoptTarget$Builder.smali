.class final Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget$Builder;
.super Lcom/android/server/art/Dexopter$DexoptTarget$Builder;
.source "AutoValue_Dexopter_DexoptTarget.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Builder"
.end annotation


# instance fields
.field private compilerFilter:Ljava/lang/String;

.field private dexInfo:Lcom/android/server/art/model/DetailedDexInfo;

.field private dmPath:Lcom/android/server/art/DexMetadataPath;

.field private isInDalvikCache:Z

.field private isa:Ljava/lang/String;

.field private set$0:B


# direct methods
.method constructor <init>()V
    .registers 1

    .line 114
    invoke-direct {p0}, Lcom/android/server/art/Dexopter$DexoptTarget$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method build()Lcom/android/server/art/Dexopter$DexoptTarget;
    .registers 10

    .line 153
    iget-byte v0, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget$Builder;->set$0:B

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1d

    iget-object v3, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget$Builder;->dexInfo:Lcom/android/server/art/model/DetailedDexInfo;

    if-eqz v3, :cond_1d

    iget-object v4, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget$Builder;->isa:Ljava/lang/String;

    if-eqz v4, :cond_1d

    iget-object v6, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget$Builder;->compilerFilter:Ljava/lang/String;

    if-nez v6, :cond_12

    goto :goto_1d

    .line 172
    :cond_12
    new-instance v2, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;

    iget-boolean v5, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget$Builder;->isInDalvikCache:Z

    iget-object v7, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget$Builder;->dmPath:Lcom/android/server/art/DexMetadataPath;

    const/4 v8, 0x0

    invoke-direct/range {v2 .. v8}, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;-><init>(Lcom/android/server/art/model/DetailedDexInfo;Ljava/lang/String;ZLjava/lang/String;Lcom/android/server/art/DexMetadataPath;Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget-IA;)V

    return-object v2

    .line 157
    :cond_1d
    :goto_1d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 158
    iget-object v2, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget$Builder;->dexInfo:Lcom/android/server/art/model/DetailedDexInfo;

    if-nez v2, :cond_2b

    .line 159
    const-string v2, " dexInfo"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 161
    :cond_2b
    iget-object v2, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget$Builder;->isa:Ljava/lang/String;

    if-nez v2, :cond_34

    .line 162
    const-string v2, " isa"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 164
    :cond_34
    iget-byte v2, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget$Builder;->set$0:B

    and-int/2addr v1, v2

    if-nez v1, :cond_3e

    .line 165
    const-string v1, " isInDalvikCache"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 167
    :cond_3e
    iget-object p0, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget$Builder;->compilerFilter:Ljava/lang/String;

    if-nez p0, :cond_47

    .line 168
    const-string p0, " compilerFilter"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    :cond_47
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Missing required properties:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method setCompilerFilter(Ljava/lang/String;)Lcom/android/server/art/Dexopter$DexoptTarget$Builder;
    .registers 2

    if-eqz p1, :cond_5

    .line 143
    iput-object p1, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget$Builder;->compilerFilter:Ljava/lang/String;

    return-object p0

    .line 141
    :cond_5
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null compilerFilter"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method setDexInfo(Lcom/android/server/art/model/DetailedDexInfo;)Lcom/android/server/art/Dexopter$DexoptTarget$Builder;
    .registers 2

    if-eqz p1, :cond_5

    .line 121
    iput-object p1, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget$Builder;->dexInfo:Lcom/android/server/art/model/DetailedDexInfo;

    return-object p0

    .line 119
    :cond_5
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null dexInfo"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method setDmPath(Lcom/android/server/art/DexMetadataPath;)Lcom/android/server/art/Dexopter$DexoptTarget$Builder;
    .registers 2

    .line 148
    iput-object p1, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget$Builder;->dmPath:Lcom/android/server/art/DexMetadataPath;

    return-object p0
.end method

.method setIsInDalvikCache(Z)Lcom/android/server/art/Dexopter$DexoptTarget$Builder;
    .registers 2

    .line 134
    iput-boolean p1, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget$Builder;->isInDalvikCache:Z

    .line 135
    iget-byte p1, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x1

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget$Builder;->set$0:B

    return-object p0
.end method

.method setIsa(Ljava/lang/String;)Lcom/android/server/art/Dexopter$DexoptTarget$Builder;
    .registers 2

    if-eqz p1, :cond_5

    .line 129
    iput-object p1, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget$Builder;->isa:Ljava/lang/String;

    return-object p0

    .line 127
    :cond_5
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null isa"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
