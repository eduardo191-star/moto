.class Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager$Injector;
.super Ljava/lang/Object;
.source "SdkSandboxRestrictionManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Injector"
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mSdkDexVerifier:Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager$Injector;->mContext:Landroid/content/Context;

    .line 68
    invoke-static {}, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->getInstance()Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager$Injector;->mSdkDexVerifier:Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;

    return-void
.end method


# virtual methods
.method getCurrentSdkLevel()I
    .registers 1

    .line 76
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    return p0
.end method

.method getPackageManagerHelper(I)Lcom/android/server/sdksandbox/helpers/PackageManagerHelper;
    .registers 3

    .line 72
    new-instance v0, Lcom/android/server/sdksandbox/helpers/PackageManagerHelper;

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager$Injector;->mContext:Landroid/content/Context;

    invoke-direct {v0, p0, p1}, Lcom/android/server/sdksandbox/helpers/PackageManagerHelper;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method

.method getSdkDexVerifier()Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;
    .registers 1

    .line 80
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager$Injector;->mSdkDexVerifier:Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;

    return-object p0
.end method
