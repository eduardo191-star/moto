.class public abstract Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;
.super Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;
.source "DexUseManagerLocal.java"

# interfaces
.implements Lcom/android/server/art/model/DetailedDexInfo;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/DexUseManagerLocal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "CheckedSecondaryDexInfo"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1090
    invoke-direct {p0}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;-><init>()V

    return-void
.end method

.method static create(Ljava/lang/String;Landroid/os/UserHandle;Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;ZI)Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;
    .registers 15

    .line 1096
    new-instance v0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;

    .line 1097
    invoke-static {p3}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v4

    .line 1098
    invoke-static {p4}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v5

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;-><init>(Ljava/lang/String;Landroid/os/UserHandle;Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;ZI)V

    return-object v0
.end method


# virtual methods
.method public abstract fileVisibility()I
.end method
