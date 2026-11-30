.class public abstract Lcom/android/server/art/ArtFileManager$Options$Builder;
.super Ljava/lang/Object;
.source "ArtFileManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/ArtFileManager$Options;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Builder"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 302
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract build()Lcom/android/server/art/ArtFileManager$Options;
.end method

.method public abstract setExcludeForObsoleteDexesAndLoaders(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;
.end method

.method public abstract setExcludeObsoleteClcs(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;
.end method

.method public abstract setForPrimaryDex(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;
.end method

.method public abstract setForSecondaryDex(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;
.end method
