.class public abstract Lcom/android/server/art/model/DexContainerFileUseInfo;
.super Ljava/lang/Object;
.source "DexContainerFileUseInfo.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation


# direct methods
.method protected constructor <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/Set;)Lcom/android/server/art/model/DexContainerFileUseInfo;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/os/UserHandle;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/android/server/art/model/DexContainerFileUseInfo;"
        }
    .end annotation

    .line 45
    new-instance v0, Lcom/android/server/art/model/AutoValue_DexContainerFileUseInfo;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/art/model/AutoValue_DexContainerFileUseInfo;-><init>(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/Set;)V

    return-object v0
.end method


# virtual methods
.method public abstract getDexContainerFile()Ljava/lang/String;
.end method

.method public abstract getLoadingPackages()Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getUserHandle()Landroid/os/UserHandle;
.end method
