.class Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;
.super Ljava/lang/Object;
.source "LoadSdkSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/LoadSdkSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SdkProviderInfo"
.end annotation


# instance fields
.field private final mApplicationInfo:Landroid/content/pm/ApplicationInfo;

.field private final mSdkInfo:Landroid/content/pm/SharedLibraryInfo;

.field private final mSdkProviderClassName:Ljava/lang/String;


# direct methods
.method private constructor <init>(Landroid/content/pm/ApplicationInfo;Landroid/content/pm/SharedLibraryInfo;Ljava/lang/String;)V
    .registers 4

    .line 738
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 739
    iput-object p1, p0, Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;->mApplicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 740
    iput-object p2, p0, Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;->mSdkInfo:Landroid/content/pm/SharedLibraryInfo;

    .line 741
    iput-object p3, p0, Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;->mSdkProviderClassName:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Landroid/content/pm/ApplicationInfo;Landroid/content/pm/SharedLibraryInfo;Ljava/lang/String;Lcom/android/server/sdksandbox/LoadSdkSession-IA;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;-><init>(Landroid/content/pm/ApplicationInfo;Landroid/content/pm/SharedLibraryInfo;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getApplicationInfo()Landroid/content/pm/ApplicationInfo;
    .registers 1

    .line 753
    iget-object p0, p0, Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;->mApplicationInfo:Landroid/content/pm/ApplicationInfo;

    return-object p0
.end method

.method public getSdkInfo()Landroid/content/pm/SharedLibraryInfo;
    .registers 1

    .line 745
    iget-object p0, p0, Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;->mSdkInfo:Landroid/content/pm/SharedLibraryInfo;

    return-object p0
.end method

.method public getSdkProviderClassName()Ljava/lang/String;
    .registers 1

    .line 749
    iget-object p0, p0, Lcom/android/server/sdksandbox/LoadSdkSession$SdkProviderInfo;->mSdkProviderClassName:Ljava/lang/String;

    return-object p0
.end method
