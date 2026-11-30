.class public abstract Lcom/android/server/art/ArtFileManager$Options;
.super Ljava/lang/Object;
.source "ArtFileManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/ArtFileManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Options"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/ArtFileManager$Options$Builder;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 281
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static builder()Lcom/android/server/art/ArtFileManager$Options$Builder;
    .registers 2

    .line 294
    new-instance v0, Lcom/android/server/art/AutoValue_ArtFileManager_Options$Builder;

    invoke-direct {v0}, Lcom/android/server/art/AutoValue_ArtFileManager_Options$Builder;-><init>()V

    const/4 v1, 0x0

    .line 295
    invoke-virtual {v0, v1}, Lcom/android/server/art/AutoValue_ArtFileManager_Options$Builder;->setForPrimaryDex(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v0

    .line 296
    invoke-virtual {v0, v1}, Lcom/android/server/art/ArtFileManager$Options$Builder;->setForSecondaryDex(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v0

    .line 297
    invoke-virtual {v0, v1}, Lcom/android/server/art/ArtFileManager$Options$Builder;->setExcludeObsoleteClcs(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v0

    .line 298
    invoke-virtual {v0, v1}, Lcom/android/server/art/ArtFileManager$Options$Builder;->setExcludeForObsoleteDexesAndLoaders(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public abstract excludeForObsoleteDexesAndLoaders()Z
.end method

.method public abstract excludeObsoleteClcs()Z
.end method

.method public abstract forPrimaryDex()Z
.end method

.method public abstract forSecondaryDex()Z
.end method
