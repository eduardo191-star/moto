.class public Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;
.super Ljava/lang/Object;
.source "PrimaryDexUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/PrimaryDexUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PrimaryDexInfo"
.end annotation


# instance fields
.field private final mSplit:Lcom/android/server/pm/pkg/AndroidPackageSplit;


# direct methods
.method constructor <init>(Lcom/android/server/pm/pkg/AndroidPackageSplit;)V
    .registers 2

    .line 369
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 370
    iput-object p1, p0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->mSplit:Lcom/android/server/pm/pkg/AndroidPackageSplit;

    return-void
.end method


# virtual methods
.method public dexPath()Ljava/lang/String;
    .registers 1

    .line 375
    iget-object p0, p0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->mSplit:Lcom/android/server/pm/pkg/AndroidPackageSplit;

    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackageSplit;->getPath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hasCode()Z
    .registers 1

    .line 380
    iget-object p0, p0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->mSplit:Lcom/android/server/pm/pkg/AndroidPackageSplit;

    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackageSplit;->isHasCode()Z

    move-result p0

    return p0
.end method

.method public splitName()Ljava/lang/String;
    .registers 1

    .line 385
    iget-object p0, p0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;->mSplit:Lcom/android/server/pm/pkg/AndroidPackageSplit;

    invoke-interface {p0}, Lcom/android/server/pm/pkg/AndroidPackageSplit;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
