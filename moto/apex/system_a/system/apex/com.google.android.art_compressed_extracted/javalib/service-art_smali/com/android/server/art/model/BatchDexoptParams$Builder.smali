.class public final Lcom/android/server/art/model/BatchDexoptParams$Builder;
.super Ljava/lang/Object;
.source "BatchDexoptParams.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/model/BatchDexoptParams;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private mDexoptParams:Lcom/android/server/art/model/DexoptParams;

.field private mPackageNames:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/util/List;Lcom/android/server/art/model/DexoptParams;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/android/server/art/model/DexoptParams;",
            ")V"
        }
    .end annotation

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Lcom/android/server/art/model/BatchDexoptParams$Builder;->mPackageNames:Ljava/util/List;

    .line 50
    iput-object p2, p0, Lcom/android/server/art/model/BatchDexoptParams$Builder;->mDexoptParams:Lcom/android/server/art/model/DexoptParams;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/art/model/BatchDexoptParams;
    .registers 3

    .line 80
    new-instance v0, Lcom/android/server/art/model/AutoValue_BatchDexoptParams;

    iget-object v1, p0, Lcom/android/server/art/model/BatchDexoptParams$Builder;->mPackageNames:Ljava/util/List;

    iget-object p0, p0, Lcom/android/server/art/model/BatchDexoptParams$Builder;->mDexoptParams:Lcom/android/server/art/model/DexoptParams;

    invoke-direct {v0, v1, p0}, Lcom/android/server/art/model/AutoValue_BatchDexoptParams;-><init>(Ljava/util/List;Lcom/android/server/art/model/DexoptParams;)V

    return-object v0
.end method

.method public setDexoptParams(Lcom/android/server/art/model/DexoptParams;)Lcom/android/server/art/model/BatchDexoptParams$Builder;
    .registers 2

    .line 73
    iput-object p1, p0, Lcom/android/server/art/model/BatchDexoptParams$Builder;->mDexoptParams:Lcom/android/server/art/model/DexoptParams;

    return-object p0
.end method

.method public setPackages(Ljava/util/List;)Lcom/android/server/art/model/BatchDexoptParams$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/android/server/art/model/BatchDexoptParams$Builder;"
        }
    .end annotation

    .line 61
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/art/model/BatchDexoptParams$Builder;->mPackageNames:Ljava/util/List;

    return-object p0
.end method
