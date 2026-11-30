.class public abstract Lcom/android/server/art/model/DexoptStatus;
.super Ljava/lang/Object;
.source "DexoptStatus.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;
    }
.end annotation


# direct methods
.method protected constructor <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(Ljava/util/List;)Lcom/android/server/art/model/DexoptStatus;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;",
            ">;)",
            "Lcom/android/server/art/model/DexoptStatus;"
        }
    .end annotation

    .line 43
    new-instance v0, Lcom/android/server/art/model/AutoValue_DexoptStatus;

    invoke-direct {v0, p0}, Lcom/android/server/art/model/AutoValue_DexoptStatus;-><init>(Ljava/util/List;)V

    return-object v0
.end method


# virtual methods
.method public abstract getDexContainerFileDexoptStatuses()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;",
            ">;"
        }
    .end annotation
.end method
