.class Lcom/motorola/server/security/securevault/AppPolicy$IndividualPackageRunnable;
.super Ljava/lang/Object;
.source "AppPolicy.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private mPackageName:Ljava/lang/String;

.field private mPm:Landroid/content/pm/PackageManager;

.field final synthetic this$0:Lcom/motorola/server/security/securevault/AppPolicy;


# direct methods
.method public constructor <init>(Lcom/motorola/server/security/securevault/AppPolicy;Ljava/lang/String;Landroid/content/pm/PackageManager;)V
    .registers 4

    .line 371
    iput-object p1, p0, Lcom/motorola/server/security/securevault/AppPolicy$IndividualPackageRunnable;->this$0:Lcom/motorola/server/security/securevault/AppPolicy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 372
    iput-object p2, p0, Lcom/motorola/server/security/securevault/AppPolicy$IndividualPackageRunnable;->mPackageName:Ljava/lang/String;

    .line 373
    iput-object p3, p0, Lcom/motorola/server/security/securevault/AppPolicy$IndividualPackageRunnable;->mPm:Landroid/content/pm/PackageManager;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 377
    iget-object v0, p0, Lcom/motorola/server/security/securevault/AppPolicy$IndividualPackageRunnable;->this$0:Lcom/motorola/server/security/securevault/AppPolicy;

    iget-object v1, p0, Lcom/motorola/server/security/securevault/AppPolicy$IndividualPackageRunnable;->mPackageName:Ljava/lang/String;

    iget-object p0, p0, Lcom/motorola/server/security/securevault/AppPolicy$IndividualPackageRunnable;->mPm:Landroid/content/pm/PackageManager;

    invoke-static {v0, v1, p0}, Lcom/motorola/server/security/securevault/AppPolicy;->-$$Nest$mmaybeUninstallPackageInVaultContext(Lcom/motorola/server/security/securevault/AppPolicy;Ljava/lang/String;Landroid/content/pm/PackageManager;)V

    return-void
.end method
