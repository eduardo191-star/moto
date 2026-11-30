.class abstract Lcom/android/server/art/Dexopter$GetDexoptNeededOptions$Builder;
.super Ljava/lang/Object;
.source "Dexopter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/Dexopter$GetDexoptNeededOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "Builder"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 794
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method abstract build()Lcom/android/server/art/Dexopter$GetDexoptNeededOptions;
.end method

.method abstract setFlags(I)Lcom/android/server/art/Dexopter$GetDexoptNeededOptions$Builder;
.end method

.method abstract setNeedsToBePublic(Z)Lcom/android/server/art/Dexopter$GetDexoptNeededOptions$Builder;
.end method

.method abstract setProfileMerged(Z)Lcom/android/server/art/Dexopter$GetDexoptNeededOptions$Builder;
.end method
