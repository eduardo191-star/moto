.class public abstract Lcom/android/server/art/model/BatchDexoptParams;
.super Ljava/lang/Object;
.source "BatchDexoptParams.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/model/BatchDexoptParams$Builder;
    }
.end annotation


# direct methods
.method protected constructor <init>()V
    .registers 1

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fromProto(Lcom/android/server/art/proto/BatchDexoptParamsProto;)Lcom/android/server/art/model/BatchDexoptParams;
    .registers 3

    .line 95
    new-instance v0, Lcom/android/server/art/model/BatchDexoptParams$Builder;

    .line 96
    invoke-virtual {p0}, Lcom/android/server/art/proto/BatchDexoptParamsProto;->getPackageList()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p0}, Lcom/android/server/art/proto/BatchDexoptParamsProto;->getDexoptParams()Lcom/android/server/art/proto/DexoptParamsProto;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/model/DexoptParams;->fromProto(Lcom/android/server/art/proto/DexoptParamsProto;)Lcom/android/server/art/model/DexoptParams;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/android/server/art/model/BatchDexoptParams$Builder;-><init>(Ljava/util/List;Lcom/android/server/art/model/DexoptParams;)V

    .line 97
    invoke-virtual {v0}, Lcom/android/server/art/model/BatchDexoptParams$Builder;->build()Lcom/android/server/art/model/BatchDexoptParams;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public abstract getDexoptParams()Lcom/android/server/art/model/DexoptParams;
.end method

.method public abstract getPackages()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public toProto()Lcom/android/server/art/proto/BatchDexoptParamsProto;
    .registers 3

    .line 102
    invoke-static {}, Lcom/android/server/art/proto/BatchDexoptParamsProto;->newBuilder()Lcom/android/server/art/proto/BatchDexoptParamsProto$Builder;

    move-result-object v0

    .line 103
    invoke-virtual {p0}, Lcom/android/server/art/model/BatchDexoptParams;->getPackages()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/art/proto/BatchDexoptParamsProto$Builder;->addAllPackage(Ljava/lang/Iterable;)Lcom/android/server/art/proto/BatchDexoptParamsProto$Builder;

    move-result-object v0

    .line 104
    invoke-virtual {p0}, Lcom/android/server/art/model/BatchDexoptParams;->getDexoptParams()Lcom/android/server/art/model/DexoptParams;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/model/DexoptParams;->toProto()Lcom/android/server/art/proto/DexoptParamsProto;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/art/proto/BatchDexoptParamsProto$Builder;->setDexoptParams(Lcom/android/server/art/proto/DexoptParamsProto;)Lcom/android/server/art/proto/BatchDexoptParamsProto$Builder;

    move-result-object p0

    .line 105
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Lcom/android/server/art/proto/BatchDexoptParamsProto;

    return-object p0
.end method
