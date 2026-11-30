.class public final synthetic Lcom/motorola/server/enterprise/debugtools/PolicyStatus$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/enterprise/debugtools/PolicyStatus;

.field public final synthetic f$1:Landroid/util/IndentingPrintWriter;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/enterprise/debugtools/PolicyStatus;Landroid/util/IndentingPrintWriter;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/debugtools/PolicyStatus$$ExternalSyntheticLambda2;->f$0:Lcom/motorola/server/enterprise/debugtools/PolicyStatus;

    iput-object p2, p0, Lcom/motorola/server/enterprise/debugtools/PolicyStatus$$ExternalSyntheticLambda2;->f$1:Landroid/util/IndentingPrintWriter;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/motorola/server/enterprise/debugtools/PolicyStatus$$ExternalSyntheticLambda2;->f$0:Lcom/motorola/server/enterprise/debugtools/PolicyStatus;

    iget-object p0, p0, Lcom/motorola/server/enterprise/debugtools/PolicyStatus$$ExternalSyntheticLambda2;->f$1:Landroid/util/IndentingPrintWriter;

    invoke-static {v0, p0}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->$r8$lambda$1nx8UCviAVi-Pz1227xRwNKZHXg(Lcom/motorola/server/enterprise/debugtools/PolicyStatus;Landroid/util/IndentingPrintWriter;)V

    return-void
.end method
