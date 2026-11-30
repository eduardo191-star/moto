.class public Lcom/android/server/art/model/DexoptParams;
.super Ljava/lang/Object;
.source "DexoptParams.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/model/DexoptParams$Builder;
    }
.end annotation


# static fields
.field public static final COMPILER_FILTER_NOOP:Ljava/lang/String; = "skip"


# instance fields
.field private mCompilerFilter:Ljava/lang/String;

.field private mFlags:I

.field private mLoggingFd:Landroid/os/ParcelFileDescriptor;

.field private mPriorityClass:I

.field private mReason:Ljava/lang/String;

.field private mSplitName:Ljava/lang/String;

.field private mVerboseLogTags:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCompilerFilter(Lcom/android/server/art/model/DexoptParams;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/art/model/DexoptParams;->mCompilerFilter:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFlags(Lcom/android/server/art/model/DexoptParams;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/art/model/DexoptParams;->mFlags:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmPriorityClass(Lcom/android/server/art/model/DexoptParams;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/art/model/DexoptParams;->mPriorityClass:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmReason(Lcom/android/server/art/model/DexoptParams;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/art/model/DexoptParams;->mReason:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSplitName(Lcom/android/server/art/model/DexoptParams;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/art/model/DexoptParams;->mSplitName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmCompilerFilter(Lcom/android/server/art/model/DexoptParams;Ljava/lang/String;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/art/model/DexoptParams;->mCompilerFilter:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmFlags(Lcom/android/server/art/model/DexoptParams;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/art/model/DexoptParams;->mFlags:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLoggingFd(Lcom/android/server/art/model/DexoptParams;Landroid/os/ParcelFileDescriptor;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/art/model/DexoptParams;->mLoggingFd:Landroid/os/ParcelFileDescriptor;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmPriorityClass(Lcom/android/server/art/model/DexoptParams;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/art/model/DexoptParams;->mPriorityClass:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmReason(Lcom/android/server/art/model/DexoptParams;Ljava/lang/String;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/art/model/DexoptParams;->mReason:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSplitName(Lcom/android/server/art/model/DexoptParams;Ljava/lang/String;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/art/model/DexoptParams;->mSplitName:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmVerboseLogTags(Lcom/android/server/art/model/DexoptParams;Ljava/lang/String;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/art/model/DexoptParams;->mVerboseLogTags:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 3

    .line 209
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 201
    iput v0, p0, Lcom/android/server/art/model/DexoptParams;->mFlags:I

    .line 202
    const-string v0, ""

    iput-object v0, p0, Lcom/android/server/art/model/DexoptParams;->mCompilerFilter:Ljava/lang/String;

    const/4 v1, -0x1

    .line 203
    iput v1, p0, Lcom/android/server/art/model/DexoptParams;->mPriorityClass:I

    .line 204
    iput-object v0, p0, Lcom/android/server/art/model/DexoptParams;->mReason:Ljava/lang/String;

    const/4 v0, 0x0

    .line 205
    iput-object v0, p0, Lcom/android/server/art/model/DexoptParams;->mSplitName:Ljava/lang/String;

    .line 206
    iput-object v0, p0, Lcom/android/server/art/model/DexoptParams;->mLoggingFd:Landroid/os/ParcelFileDescriptor;

    .line 207
    iput-object v0, p0, Lcom/android/server/art/model/DexoptParams;->mVerboseLogTags:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/art/model/DexoptParams-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/model/DexoptParams;-><init>()V

    return-void
.end method

.method public static fromProto(Lcom/android/server/art/proto/DexoptParamsProto;)Lcom/android/server/art/model/DexoptParams;
    .registers 4

    .line 263
    new-instance v0, Lcom/android/server/art/model/DexoptParams$Builder;

    invoke-virtual {p0}, Lcom/android/server/art/proto/DexoptParamsProto;->getReason()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/server/art/proto/DexoptParamsProto;->getFlags()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/android/server/art/model/DexoptParams$Builder;-><init>(Ljava/lang/String;I)V

    .line 264
    invoke-virtual {p0}, Lcom/android/server/art/proto/DexoptParamsProto;->getCompilerFilter()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/art/model/DexoptParams$Builder;->setCompilerFilter(Ljava/lang/String;)Lcom/android/server/art/model/DexoptParams$Builder;

    move-result-object v0

    .line 265
    invoke-virtual {p0}, Lcom/android/server/art/proto/DexoptParamsProto;->getPriorityClass()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/server/art/model/DexoptParams$Builder;->setPriorityClass(I)Lcom/android/server/art/model/DexoptParams$Builder;

    move-result-object p0

    .line 266
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptParams$Builder;->build()Lcom/android/server/art/model/DexoptParams;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getCompilerFilter()Ljava/lang/String;
    .registers 1

    .line 218
    iget-object p0, p0, Lcom/android/server/art/model/DexoptParams;->mCompilerFilter:Ljava/lang/String;

    return-object p0
.end method

.method public getFlags()I
    .registers 1

    .line 213
    iget p0, p0, Lcom/android/server/art/model/DexoptParams;->mFlags:I

    return p0
.end method

.method public getLoggingFd()Landroid/os/ParcelFileDescriptor;
    .registers 1

    .line 243
    iget-object p0, p0, Lcom/android/server/art/model/DexoptParams;->mLoggingFd:Landroid/os/ParcelFileDescriptor;

    return-object p0
.end method

.method public getPriorityClass()I
    .registers 1

    .line 223
    iget p0, p0, Lcom/android/server/art/model/DexoptParams;->mPriorityClass:I

    return p0
.end method

.method public getReason()Ljava/lang/String;
    .registers 1

    .line 233
    iget-object p0, p0, Lcom/android/server/art/model/DexoptParams;->mReason:Ljava/lang/String;

    return-object p0
.end method

.method public getSplitName()Ljava/lang/String;
    .registers 1

    .line 238
    iget-object p0, p0, Lcom/android/server/art/model/DexoptParams;->mSplitName:Ljava/lang/String;

    return-object p0
.end method

.method public getVerboseLogTags()Ljava/lang/String;
    .registers 1

    .line 248
    iget-object p0, p0, Lcom/android/server/art/model/DexoptParams;->mVerboseLogTags:Ljava/lang/String;

    return-object p0
.end method

.method public toBuilder()Lcom/android/server/art/model/DexoptParams$Builder;
    .registers 4

    .line 253
    new-instance v0, Lcom/android/server/art/model/DexoptParams$Builder;

    iget-object v1, p0, Lcom/android/server/art/model/DexoptParams;->mReason:Ljava/lang/String;

    iget v2, p0, Lcom/android/server/art/model/DexoptParams;->mFlags:I

    invoke-direct {v0, v1, v2}, Lcom/android/server/art/model/DexoptParams$Builder;-><init>(Ljava/lang/String;I)V

    iget-object v1, p0, Lcom/android/server/art/model/DexoptParams;->mCompilerFilter:Ljava/lang/String;

    .line 254
    invoke-virtual {v0, v1}, Lcom/android/server/art/model/DexoptParams$Builder;->setCompilerFilter(Ljava/lang/String;)Lcom/android/server/art/model/DexoptParams$Builder;

    move-result-object v0

    iget v1, p0, Lcom/android/server/art/model/DexoptParams;->mPriorityClass:I

    .line 255
    invoke-virtual {v0, v1}, Lcom/android/server/art/model/DexoptParams$Builder;->setPriorityClass(I)Lcom/android/server/art/model/DexoptParams$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/art/model/DexoptParams;->mSplitName:Ljava/lang/String;

    .line 256
    invoke-virtual {v0, v1}, Lcom/android/server/art/model/DexoptParams$Builder;->setSplitName(Ljava/lang/String;)Lcom/android/server/art/model/DexoptParams$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/art/model/DexoptParams;->mLoggingFd:Landroid/os/ParcelFileDescriptor;

    .line 257
    invoke-virtual {v0, v1}, Lcom/android/server/art/model/DexoptParams$Builder;->setLoggingFd(Landroid/os/ParcelFileDescriptor;)Lcom/android/server/art/model/DexoptParams$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/art/model/DexoptParams;->mVerboseLogTags:Ljava/lang/String;

    .line 258
    invoke-virtual {v0, p0}, Lcom/android/server/art/model/DexoptParams$Builder;->setVerboseLogTags(Ljava/lang/String;)Lcom/android/server/art/model/DexoptParams$Builder;

    move-result-object p0

    return-object p0
.end method

.method public toProto()Lcom/android/server/art/proto/DexoptParamsProto;
    .registers 3

    .line 273
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptParams;->getSplitName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    invoke-static {v0}, Lcom/android/server/art/Utils;->check(Z)V

    .line 275
    invoke-static {}, Lcom/android/server/art/proto/DexoptParamsProto;->newBuilder()Lcom/android/server/art/proto/DexoptParamsProto$Builder;

    move-result-object v0

    .line 276
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptParams;->getFlags()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/art/proto/DexoptParamsProto$Builder;->setFlags(I)Lcom/android/server/art/proto/DexoptParamsProto$Builder;

    move-result-object v0

    .line 277
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptParams;->getCompilerFilter()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/art/proto/DexoptParamsProto$Builder;->setCompilerFilter(Ljava/lang/String;)Lcom/android/server/art/proto/DexoptParamsProto$Builder;

    move-result-object v0

    .line 278
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptParams;->getPriorityClass()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/art/proto/DexoptParamsProto$Builder;->setPriorityClass(I)Lcom/android/server/art/proto/DexoptParamsProto$Builder;

    move-result-object v0

    .line 279
    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptParams;->getReason()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/art/proto/DexoptParamsProto$Builder;->setReason(Ljava/lang/String;)Lcom/android/server/art/proto/DexoptParamsProto$Builder;

    move-result-object p0

    .line 280
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/proto/DexoptParamsProto;

    return-object p0
.end method
