.class abstract Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheKey;
.super Ljava/lang/Object;
.source "DexUseManagerLocal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "CacheKey"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 1355
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static create(Ljava/lang/String;Landroid/os/UserHandle;)Lcom/android/server/art/DexUseManagerLocal$SecondaryDexLocationManager$CacheKey;
    .registers 3

    .line 1357
    new-instance v0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_SecondaryDexLocationManager_CacheKey;

    invoke-direct {v0, p0, p1}, Lcom/android/server/art/AutoValue_DexUseManagerLocal_SecondaryDexLocationManager_CacheKey;-><init>(Ljava/lang/String;Landroid/os/UserHandle;)V

    return-object v0
.end method


# virtual methods
.method abstract packageName()Ljava/lang/String;
.end method

.method abstract userHandle()Landroid/os/UserHandle;
.end method
