.class public Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;
.super Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;
.source "PrimaryDexUtils.java"

# interfaces
.implements Lcom/android/server/art/model/DetailedDexInfo;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/PrimaryDexUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DetailedPrimaryDexInfo"
.end annotation


# instance fields
.field private final mClassLoaderContext:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/server/pm/pkg/AndroidPackageSplit;Ljava/lang/String;)V
    .registers 3

    .line 400
    invoke-direct {p0, p1}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;-><init>(Lcom/android/server/pm/pkg/AndroidPackageSplit;)V

    .line 401
    iput-object p2, p0, Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;->mClassLoaderContext:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public classLoaderContext()Ljava/lang/String;
    .registers 1

    .line 408
    iget-object p0, p0, Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;->mClassLoaderContext:Ljava/lang/String;

    return-object p0
.end method
