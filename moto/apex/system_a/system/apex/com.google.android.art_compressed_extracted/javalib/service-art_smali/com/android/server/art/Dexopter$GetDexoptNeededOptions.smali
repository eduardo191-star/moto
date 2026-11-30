.class abstract Lcom/android/server/art/Dexopter$GetDexoptNeededOptions;
.super Ljava/lang/Object;
.source "Dexopter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/Dexopter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "GetDexoptNeededOptions"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/Dexopter$GetDexoptNeededOptions$Builder;
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 784
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static builder()Lcom/android/server/art/Dexopter$GetDexoptNeededOptions$Builder;
    .registers 1

    .line 790
    new-instance v0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions$Builder;

    invoke-direct {v0}, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions$Builder;-><init>()V

    return-object v0
.end method


# virtual methods
.method abstract flags()I
.end method

.method abstract needsToBePublic()Z
.end method

.method abstract profileMerged()Z
.end method
