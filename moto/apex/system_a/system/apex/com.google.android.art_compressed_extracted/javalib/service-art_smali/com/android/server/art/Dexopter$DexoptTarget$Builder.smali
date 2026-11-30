.class abstract Lcom/android/server/art/Dexopter$DexoptTarget$Builder;
.super Ljava/lang/Object;
.source "Dexopter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/Dexopter$DexoptTarget;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "Builder"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 773
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method abstract build()Lcom/android/server/art/Dexopter$DexoptTarget;
.end method

.method abstract setCompilerFilter(Ljava/lang/String;)Lcom/android/server/art/Dexopter$DexoptTarget$Builder;
.end method

.method abstract setDexInfo(Lcom/android/server/art/model/DetailedDexInfo;)Lcom/android/server/art/Dexopter$DexoptTarget$Builder;
.end method

.method abstract setDmPath(Lcom/android/server/art/DexMetadataPath;)Lcom/android/server/art/Dexopter$DexoptTarget$Builder;
.end method

.method abstract setIsInDalvikCache(Z)Lcom/android/server/art/Dexopter$DexoptTarget$Builder;
.end method

.method abstract setIsa(Ljava/lang/String;)Lcom/android/server/art/Dexopter$DexoptTarget$Builder;
.end method
