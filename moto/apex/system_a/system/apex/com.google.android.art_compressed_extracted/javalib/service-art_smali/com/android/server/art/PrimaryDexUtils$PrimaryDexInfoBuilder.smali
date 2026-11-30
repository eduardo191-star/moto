.class Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;
.super Ljava/lang/Object;
.source "PrimaryDexUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/PrimaryDexUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PrimaryDexInfoBuilder"
.end annotation


# instance fields
.field mClassLoaderContext:Ljava/lang/String;

.field mClassLoaderName:Ljava/lang/String;

.field mContextForChildren:Ljava/lang/String;

.field mRelativeDexPath:Ljava/lang/String;

.field mSharedLibrariesContext:Ljava/lang/String;

.field mSplit:Lcom/android/server/pm/pkg/AndroidPackageSplit;

.field mSplitDependency:Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;


# direct methods
.method constructor <init>(Lcom/android/server/pm/pkg/AndroidPackageSplit;)V
    .registers 3

    .line 423
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 414
    iput-object v0, p0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mRelativeDexPath:Ljava/lang/String;

    .line 415
    iput-object v0, p0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mClassLoaderContext:Ljava/lang/String;

    .line 416
    iput-object v0, p0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mClassLoaderName:Ljava/lang/String;

    .line 417
    iput-object v0, p0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mSplitDependency:Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;

    .line 419
    iput-object v0, p0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mSharedLibrariesContext:Ljava/lang/String;

    .line 421
    iput-object v0, p0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mContextForChildren:Ljava/lang/String;

    .line 424
    iput-object p1, p0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mSplit:Lcom/android/server/pm/pkg/AndroidPackageSplit;

    return-void
.end method


# virtual methods
.method build()Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;
    .registers 2

    .line 428
    new-instance v0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;

    iget-object p0, p0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mSplit:Lcom/android/server/pm/pkg/AndroidPackageSplit;

    invoke-direct {v0, p0}, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfo;-><init>(Lcom/android/server/pm/pkg/AndroidPackageSplit;)V

    return-object v0
.end method

.method buildDetailed()Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;
    .registers 3

    .line 432
    new-instance v0, Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;

    iget-object v1, p0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mSplit:Lcom/android/server/pm/pkg/AndroidPackageSplit;

    iget-object p0, p0, Lcom/android/server/art/PrimaryDexUtils$PrimaryDexInfoBuilder;->mClassLoaderContext:Ljava/lang/String;

    invoke-direct {v0, v1, p0}, Lcom/android/server/art/PrimaryDexUtils$DetailedPrimaryDexInfo;-><init>(Lcom/android/server/pm/pkg/AndroidPackageSplit;Ljava/lang/String;)V

    return-object v0
.end method
