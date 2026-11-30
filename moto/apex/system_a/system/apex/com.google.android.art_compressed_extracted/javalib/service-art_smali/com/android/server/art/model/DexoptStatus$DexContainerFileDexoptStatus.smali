.class public abstract Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;
.super Ljava/lang/Object;
.source "DexoptStatus.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/model/DexoptStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "DexContainerFileDexoptStatus"
.end annotation


# direct methods
.method protected constructor <init>()V
    .registers 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;
    .registers 15

    .line 69
    new-instance v0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;

    move-object v1, p0

    move v2, p1

    move v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;-><init>(Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public abstract getAbi()Ljava/lang/String;
.end method

.method public abstract getCompilationReason()Ljava/lang/String;
.end method

.method public abstract getCompilerFilter()Ljava/lang/String;
.end method

.method public abstract getDexContainerFile()Ljava/lang/String;
.end method

.method public abstract getLocationDebugString()Ljava/lang/String;
.end method

.method public abstract isPrimaryAbi()Z
.end method

.method public abstract isPrimaryDex()Z
.end method
