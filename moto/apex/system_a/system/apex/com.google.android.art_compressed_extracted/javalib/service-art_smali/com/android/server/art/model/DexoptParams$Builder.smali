.class public final Lcom/android/server/art/model/DexoptParams$Builder;
.super Ljava/lang/Object;
.source "DexoptParams.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/model/DexoptParams;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private mParams:Lcom/android/server/art/model/DexoptParams;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 58
    invoke-static {p1}, Lcom/android/server/art/model/ArtFlags;->defaultDexoptFlags(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/android/server/art/model/DexoptParams$Builder;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .registers 5

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Lcom/android/server/art/model/DexoptParams;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/art/model/DexoptParams;-><init>(Lcom/android/server/art/model/DexoptParams-IA;)V

    iput-object v0, p0, Lcom/android/server/art/model/DexoptParams$Builder;->mParams:Lcom/android/server/art/model/DexoptParams;

    .line 65
    invoke-static {v0, p1}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fputmReason(Lcom/android/server/art/model/DexoptParams;Ljava/lang/String;)V

    .line 66
    invoke-virtual {p0, p2}, Lcom/android/server/art/model/DexoptParams$Builder;->setFlags(I)Lcom/android/server/art/model/DexoptParams$Builder;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/art/model/DexoptParams;
    .registers 4

    .line 141
    iget-object v0, p0, Lcom/android/server/art/model/DexoptParams$Builder;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-static {v0}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fgetmReason(Lcom/android/server/art/model/DexoptParams;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_110

    .line 145
    iget-object v0, p0, Lcom/android/server/art/model/DexoptParams$Builder;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-static {v0}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fgetmCompilerFilter(Lcom/android/server/art/model/DexoptParams;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 146
    iget-object v0, p0, Lcom/android/server/art/model/DexoptParams$Builder;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-static {v0}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fgetmReason(Lcom/android/server/art/model/DexoptParams;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/art/ReasonMapping;->getCompilerFilterForReason(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fputmCompilerFilter(Lcom/android/server/art/model/DexoptParams;Ljava/lang/String;)V

    goto :goto_32

    .line 147
    :cond_26
    iget-object v0, p0, Lcom/android/server/art/model/DexoptParams$Builder;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-static {v0}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fgetmCompilerFilter(Lcom/android/server/art/model/DexoptParams;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/art/Utils;->isValidArtServiceCompilerFilter(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_ee

    .line 152
    :goto_32
    iget-object v0, p0, Lcom/android/server/art/model/DexoptParams$Builder;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-static {v0}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fgetmPriorityClass(Lcom/android/server/art/model/DexoptParams;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_49

    .line 153
    iget-object v0, p0, Lcom/android/server/art/model/DexoptParams$Builder;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-static {v0}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fgetmReason(Lcom/android/server/art/model/DexoptParams;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/art/ReasonMapping;->getPriorityClassForReason(Ljava/lang/String;)B

    move-result v1

    invoke-static {v0, v1}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fputmPriorityClass(Lcom/android/server/art/model/DexoptParams;I)V

    goto :goto_5b

    .line 154
    :cond_49
    iget-object v0, p0, Lcom/android/server/art/model/DexoptParams$Builder;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-static {v0}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fgetmPriorityClass(Lcom/android/server/art/model/DexoptParams;)I

    move-result v0

    if-ltz v0, :cond_cc

    iget-object v0, p0, Lcom/android/server/art/model/DexoptParams$Builder;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-static {v0}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fgetmPriorityClass(Lcom/android/server/art/model/DexoptParams;)I

    move-result v0

    const/16 v1, 0x64

    if-gt v0, v1, :cond_cc

    .line 159
    :goto_5b
    iget-object v0, p0, Lcom/android/server/art/model/DexoptParams$Builder;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-static {v0}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fgetmFlags(Lcom/android/server/art/model/DexoptParams;)I

    move-result v0

    and-int/lit8 v0, v0, 0x3

    if-eqz v0, :cond_c4

    .line 164
    iget-object v0, p0, Lcom/android/server/art/model/DexoptParams$Builder;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-static {v0}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fgetmFlags(Lcom/android/server/art/model/DexoptParams;)I

    move-result v0

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_82

    iget-object v0, p0, Lcom/android/server/art/model/DexoptParams$Builder;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-static {v0}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fgetmFlags(Lcom/android/server/art/model/DexoptParams;)I

    move-result v0

    and-int/lit8 v0, v0, 0x4

    if-nez v0, :cond_7a

    goto :goto_82

    .line 166
    :cond_7a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "FLAG_SHOULD_INCLUDE_DEPENDENCIES must not set if FLAG_FOR_PRIMARY_DEX is not set."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 171
    :cond_82
    :goto_82
    iget-object v0, p0, Lcom/android/server/art/model/DexoptParams$Builder;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-static {v0}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fgetmFlags(Lcom/android/server/art/model/DexoptParams;)I

    move-result v0

    and-int/lit8 v0, v0, 0x20

    if-eqz v0, :cond_b1

    .line 172
    iget-object v0, p0, Lcom/android/server/art/model/DexoptParams$Builder;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-static {v0}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fgetmFlags(Lcom/android/server/art/model/DexoptParams;)I

    move-result v0

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_a9

    .line 176
    iget-object v0, p0, Lcom/android/server/art/model/DexoptParams$Builder;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-static {v0}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fgetmFlags(Lcom/android/server/art/model/DexoptParams;)I

    move-result v0

    and-int/lit8 v0, v0, 0x6

    if-nez v0, :cond_a1

    goto :goto_b9

    .line 180
    :cond_a1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "FLAG_FOR_SECONDARY_DEX and FLAG_SHOULD_INCLUDE_DEPENDENCIES must not be set when FLAG_FOR_SINGLE_SPLIT is set"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 173
    :cond_a9
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "FLAG_FOR_PRIMARY_DEX must be set when FLAG_FOR_SINGLE_SPLIT is set"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 185
    :cond_b1
    iget-object v0, p0, Lcom/android/server/art/model/DexoptParams$Builder;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-static {v0}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fgetmSplitName(Lcom/android/server/art/model/DexoptParams;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_bc

    .line 191
    :goto_b9
    iget-object p0, p0, Lcom/android/server/art/model/DexoptParams$Builder;->mParams:Lcom/android/server/art/model/DexoptParams;

    return-object p0

    .line 186
    :cond_bc
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Split name must not be set when FLAG_FOR_SINGLE_SPLIT is not set"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 161
    :cond_c4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Nothing to dexopt"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 155
    :cond_cc
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid priority class "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/art/model/DexoptParams$Builder;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-static {p0}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fgetmPriorityClass(Lcom/android/server/art/model/DexoptParams;)I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ". Must be between 0 and 100"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 148
    :cond_ee
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid compiler filter \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/art/model/DexoptParams$Builder;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-static {p0}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fgetmCompilerFilter(Lcom/android/server/art/model/DexoptParams;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\'"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 142
    :cond_110
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Reason must not be empty"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setCompilerFilter(Ljava/lang/String;)Lcom/android/server/art/model/DexoptParams$Builder;
    .registers 3

    .line 94
    iget-object v0, p0, Lcom/android/server/art/model/DexoptParams$Builder;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-static {v0, p1}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fputmCompilerFilter(Lcom/android/server/art/model/DexoptParams;Ljava/lang/String;)V

    return-object p0
.end method

.method public setFlags(I)Lcom/android/server/art/model/DexoptParams$Builder;
    .registers 3

    .line 72
    iget-object v0, p0, Lcom/android/server/art/model/DexoptParams$Builder;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-static {v0, p1}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fputmFlags(Lcom/android/server/art/model/DexoptParams;I)V

    return-object p0
.end method

.method public setFlags(II)Lcom/android/server/art/model/DexoptParams$Builder;
    .registers 6

    .line 79
    iget-object v0, p0, Lcom/android/server/art/model/DexoptParams$Builder;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-static {v0}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fgetmFlags(Lcom/android/server/art/model/DexoptParams;)I

    move-result v1

    not-int v2, p2

    and-int/2addr v1, v2

    and-int/2addr p1, p2

    or-int/2addr p1, v1

    invoke-static {v0, p1}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fputmFlags(Lcom/android/server/art/model/DexoptParams;I)V

    return-object p0
.end method

.method public setLoggingFd(Landroid/os/ParcelFileDescriptor;)Lcom/android/server/art/model/DexoptParams$Builder;
    .registers 3

    .line 123
    iget-object v0, p0, Lcom/android/server/art/model/DexoptParams$Builder;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-static {v0, p1}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fputmLoggingFd(Lcom/android/server/art/model/DexoptParams;Landroid/os/ParcelFileDescriptor;)V

    return-object p0
.end method

.method public setPriorityClass(I)Lcom/android/server/art/model/DexoptParams$Builder;
    .registers 3

    .line 106
    iget-object v0, p0, Lcom/android/server/art/model/DexoptParams$Builder;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-static {v0, p1}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fputmPriorityClass(Lcom/android/server/art/model/DexoptParams;I)V

    return-object p0
.end method

.method public setSplitName(Ljava/lang/String;)Lcom/android/server/art/model/DexoptParams$Builder;
    .registers 3

    .line 116
    iget-object v0, p0, Lcom/android/server/art/model/DexoptParams$Builder;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-static {v0, p1}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fputmSplitName(Lcom/android/server/art/model/DexoptParams;Ljava/lang/String;)V

    return-object p0
.end method

.method public setVerboseLogTags(Ljava/lang/String;)Lcom/android/server/art/model/DexoptParams$Builder;
    .registers 3

    .line 130
    iget-object v0, p0, Lcom/android/server/art/model/DexoptParams$Builder;->mParams:Lcom/android/server/art/model/DexoptParams;

    invoke-static {v0, p1}, Lcom/android/server/art/model/DexoptParams;->-$$Nest$fputmVerboseLogTags(Lcom/android/server/art/model/DexoptParams;Ljava/lang/String;)V

    return-object p0
.end method
