.class public final Lcom/motorola/server/security/frameworkproxy/PackageManagerProxy;
.super Ljava/lang/Object;
.source "PackageManagerProxy.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 16
    const-class v0, Lcom/motorola/server/security/frameworkproxy/PackageManagerProxy;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/security/frameworkproxy/PackageManagerProxy;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getPackageManagerInternal()Landroid/content/pm/PackageManagerInternal;
    .registers 1

    .line 28
    const-class v0, Landroid/content/pm/PackageManagerInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/PackageManagerInternal;

    return-object v0
.end method

.method public static updateLabelAndIcon(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 4
    .param p0, "component"    # Landroid/content/ComponentName;
    .param p1, "label"    # Ljava/lang/String;
    .param p2, "iconResourceId"    # Ljava/lang/Integer;

    .line 19
    invoke-static {}, Lcom/motorola/server/security/frameworkproxy/PackageManagerProxy;->getPackageManagerInternal()Landroid/content/pm/PackageManagerInternal;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Landroid/content/pm/PackageManagerInternal;->updateLabelAndIcon(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 20
    return-void
.end method
