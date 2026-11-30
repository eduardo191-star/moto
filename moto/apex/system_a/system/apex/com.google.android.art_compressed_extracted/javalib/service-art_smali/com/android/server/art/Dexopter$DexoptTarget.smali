.class abstract Lcom/android/server/art/Dexopter$DexoptTarget;
.super Ljava/lang/Object;
.source "Dexopter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/Dexopter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "DexoptTarget"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/Dexopter$DexoptTarget$Builder;
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 761
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static builder()Lcom/android/server/art/Dexopter$DexoptTarget$Builder;
    .registers 1

    .line 769
    new-instance v0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget$Builder;

    invoke-direct {v0}, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget$Builder;-><init>()V

    return-object v0
.end method


# virtual methods
.method abstract compilerFilter()Ljava/lang/String;
.end method

.method abstract dexInfo()Lcom/android/server/art/model/DetailedDexInfo;
.end method

.method abstract dmPath()Lcom/android/server/art/DexMetadataPath;
.end method

.method abstract isInDalvikCache()Z
.end method

.method abstract isa()Ljava/lang/String;
.end method
