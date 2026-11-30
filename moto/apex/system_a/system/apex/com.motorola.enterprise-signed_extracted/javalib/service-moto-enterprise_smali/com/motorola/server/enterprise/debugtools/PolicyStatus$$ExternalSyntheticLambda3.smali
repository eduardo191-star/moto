.class public final synthetic Lcom/motorola/server/enterprise/debugtools/PolicyStatus$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/enterprise/debugtools/PolicyStatus;

.field public final synthetic f$1:Landroid/util/IndentingPrintWriter;

.field public final synthetic f$2:Lcom/motorola/server/enterprise/debugtools/DumpFlag;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/enterprise/debugtools/PolicyStatus;Landroid/util/IndentingPrintWriter;Lcom/motorola/server/enterprise/debugtools/DumpFlag;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/debugtools/PolicyStatus$$ExternalSyntheticLambda3;->f$0:Lcom/motorola/server/enterprise/debugtools/PolicyStatus;

    iput-object p2, p0, Lcom/motorola/server/enterprise/debugtools/PolicyStatus$$ExternalSyntheticLambda3;->f$1:Landroid/util/IndentingPrintWriter;

    iput-object p3, p0, Lcom/motorola/server/enterprise/debugtools/PolicyStatus$$ExternalSyntheticLambda3;->f$2:Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/motorola/server/enterprise/debugtools/PolicyStatus$$ExternalSyntheticLambda3;->f$0:Lcom/motorola/server/enterprise/debugtools/PolicyStatus;

    iget-object v1, p0, Lcom/motorola/server/enterprise/debugtools/PolicyStatus$$ExternalSyntheticLambda3;->f$1:Landroid/util/IndentingPrintWriter;

    iget-object p0, p0, Lcom/motorola/server/enterprise/debugtools/PolicyStatus$$ExternalSyntheticLambda3;->f$2:Lcom/motorola/server/enterprise/debugtools/DumpFlag;

    invoke-static {v0, v1, p0}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;->$r8$lambda$jNVJYKxcl31Bm5Qi3LjT_TTV4ec(Lcom/motorola/server/enterprise/debugtools/PolicyStatus;Landroid/util/IndentingPrintWriter;Lcom/motorola/server/enterprise/debugtools/DumpFlag;)V

    return-void
.end method
