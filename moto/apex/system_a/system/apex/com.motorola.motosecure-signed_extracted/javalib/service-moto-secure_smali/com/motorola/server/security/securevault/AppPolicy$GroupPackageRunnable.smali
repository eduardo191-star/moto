.class Lcom/motorola/server/security/securevault/AppPolicy$GroupPackageRunnable;
.super Ljava/lang/Object;
.source "AppPolicy.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private mUserId:I

.field final synthetic this$0:Lcom/motorola/server/security/securevault/AppPolicy;


# direct methods
.method public constructor <init>(Lcom/motorola/server/security/securevault/AppPolicy;I)V
    .registers 3

    .line 385
    iput-object p1, p0, Lcom/motorola/server/security/securevault/AppPolicy$GroupPackageRunnable;->this$0:Lcom/motorola/server/security/securevault/AppPolicy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 386
    iput p2, p0, Lcom/motorola/server/security/securevault/AppPolicy$GroupPackageRunnable;->mUserId:I

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 390
    iget-object v0, p0, Lcom/motorola/server/security/securevault/AppPolicy$GroupPackageRunnable;->this$0:Lcom/motorola/server/security/securevault/AppPolicy;

    iget p0, p0, Lcom/motorola/server/security/securevault/AppPolicy$GroupPackageRunnable;->mUserId:I

    invoke-static {v0, p0}, Lcom/motorola/server/security/securevault/AppPolicy;->-$$Nest$mremoveNotAllowedApps(Lcom/motorola/server/security/securevault/AppPolicy;I)V

    return-void
.end method
