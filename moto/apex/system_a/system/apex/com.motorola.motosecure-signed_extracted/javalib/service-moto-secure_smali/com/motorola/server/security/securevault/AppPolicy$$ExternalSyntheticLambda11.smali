.class public final synthetic Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/AppPolicy;

.field public final synthetic f$1:Landroid/content/pm/PackageManager;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/AppPolicy;Landroid/content/pm/PackageManager;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda11;->f$0:Lcom/motorola/server/security/securevault/AppPolicy;

    iput-object p2, p0, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda11;->f$1:Landroid/content/pm/PackageManager;

    iput-object p3, p0, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda11;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final call()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda11;->f$0:Lcom/motorola/server/security/securevault/AppPolicy;

    iget-object v1, p0, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda11;->f$1:Landroid/content/pm/PackageManager;

    iget-object p0, p0, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda11;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/motorola/server/security/securevault/AppPolicy;->$r8$lambda$M9Zpni1PW58G99Rw1Wg62fKBtpw(Lcom/motorola/server/security/securevault/AppPolicy;Landroid/content/pm/PackageManager;Ljava/lang/String;)V

    return-void
.end method
