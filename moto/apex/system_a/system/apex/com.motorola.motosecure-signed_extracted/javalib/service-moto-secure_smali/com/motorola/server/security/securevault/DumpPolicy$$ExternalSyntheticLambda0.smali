.class public final synthetic Lcom/motorola/server/security/securevault/DumpPolicy$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/security/securevault/DumpPolicy;

.field public final synthetic f$1:Landroid/util/IndentingPrintWriter;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/security/securevault/DumpPolicy;Landroid/util/IndentingPrintWriter;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/security/securevault/DumpPolicy$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/DumpPolicy;

    iput-object p2, p0, Lcom/motorola/server/security/securevault/DumpPolicy$$ExternalSyntheticLambda0;->f$1:Landroid/util/IndentingPrintWriter;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/motorola/server/security/securevault/DumpPolicy$$ExternalSyntheticLambda0;->f$0:Lcom/motorola/server/security/securevault/DumpPolicy;

    iget-object p0, p0, Lcom/motorola/server/security/securevault/DumpPolicy$$ExternalSyntheticLambda0;->f$1:Landroid/util/IndentingPrintWriter;

    check-cast p1, Landroid/os/Bundle;

    invoke-static {v0, p0, p1}, Lcom/motorola/server/security/securevault/DumpPolicy;->$r8$lambda$5lY8FDi6qWlb01fyZXAb4EA2IhM(Lcom/motorola/server/security/securevault/DumpPolicy;Landroid/util/IndentingPrintWriter;Landroid/os/Bundle;)V

    return-void
.end method
