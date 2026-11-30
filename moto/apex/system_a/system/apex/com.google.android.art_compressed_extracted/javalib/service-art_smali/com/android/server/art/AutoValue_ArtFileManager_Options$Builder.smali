.class final Lcom/android/server/art/AutoValue_ArtFileManager_Options$Builder;
.super Lcom/android/server/art/ArtFileManager$Options$Builder;
.source "AutoValue_ArtFileManager_Options.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/AutoValue_ArtFileManager_Options;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Builder"
.end annotation


# instance fields
.field private excludeForObsoleteDexesAndLoaders:Z

.field private excludeObsoleteClcs:Z

.field private forPrimaryDex:Z

.field private forSecondaryDex:Z

.field private set$0:B


# direct methods
.method constructor <init>()V
    .registers 1

    .line 92
    invoke-direct {p0}, Lcom/android/server/art/ArtFileManager$Options$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/art/ArtFileManager$Options;
    .registers 8

    .line 120
    iget-byte v0, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options$Builder;->set$0:B

    const/16 v1, 0xf

    if-eq v0, v1, :cond_4e

    .line 121
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 122
    iget-byte v1, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options$Builder;->set$0:B

    and-int/lit8 v1, v1, 0x1

    if-nez v1, :cond_16

    .line 123
    const-string v1, " forPrimaryDex"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 125
    :cond_16
    iget-byte v1, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options$Builder;->set$0:B

    and-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_21

    .line 126
    const-string v1, " forSecondaryDex"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    :cond_21
    iget-byte v1, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options$Builder;->set$0:B

    and-int/lit8 v1, v1, 0x4

    if-nez v1, :cond_2c

    .line 129
    const-string v1, " excludeObsoleteClcs"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 131
    :cond_2c
    iget-byte p0, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options$Builder;->set$0:B

    and-int/lit8 p0, p0, 0x8

    if-nez p0, :cond_37

    .line 132
    const-string p0, " excludeForObsoleteDexesAndLoaders"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    :cond_37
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

    .line 136
    :cond_4e
    new-instance v1, Lcom/android/server/art/AutoValue_ArtFileManager_Options;

    iget-boolean v2, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options$Builder;->forPrimaryDex:Z

    iget-boolean v3, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options$Builder;->forSecondaryDex:Z

    iget-boolean v4, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options$Builder;->excludeObsoleteClcs:Z

    iget-boolean v5, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options$Builder;->excludeForObsoleteDexesAndLoaders:Z

    const/4 v6, 0x0

    invoke-direct/range {v1 .. v6}, Lcom/android/server/art/AutoValue_ArtFileManager_Options;-><init>(ZZZZLcom/android/server/art/AutoValue_ArtFileManager_Options-IA;)V

    return-object v1
.end method

.method public setExcludeForObsoleteDexesAndLoaders(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;
    .registers 2

    .line 114
    iput-boolean p1, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options$Builder;->excludeForObsoleteDexesAndLoaders:Z

    .line 115
    iget-byte p1, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x8

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options$Builder;->set$0:B

    return-object p0
.end method

.method public setExcludeObsoleteClcs(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;
    .registers 2

    .line 108
    iput-boolean p1, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options$Builder;->excludeObsoleteClcs:Z

    .line 109
    iget-byte p1, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x4

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options$Builder;->set$0:B

    return-object p0
.end method

.method public setForPrimaryDex(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;
    .registers 2

    .line 96
    iput-boolean p1, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options$Builder;->forPrimaryDex:Z

    .line 97
    iget-byte p1, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x1

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options$Builder;->set$0:B

    return-object p0
.end method

.method public setForSecondaryDex(Z)Lcom/android/server/art/ArtFileManager$Options$Builder;
    .registers 2

    .line 102
    iput-boolean p1, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options$Builder;->forSecondaryDex:Z

    .line 103
    iget-byte p1, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x2

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options$Builder;->set$0:B

    return-object p0
.end method
