.class public final synthetic Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda9;->f$0:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda9;->f$0:Ljava/util/List;

    check-cast p1, Landroid/content/pm/ApplicationInfo;

    invoke-static {p0, p1}, Lcom/motorola/server/security/securevault/AppPolicy;->$r8$lambda$szRj1lYEt4QCmJAj9nt8nTStrQk(Ljava/util/List;Landroid/content/pm/ApplicationInfo;)Z

    move-result p0

    return p0
.end method
