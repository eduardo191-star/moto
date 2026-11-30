.class public final synthetic Lcom/android/server/compos/IsolatedCompilationJobService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/compos/IsolatedCompilationJobService$CompilationCallback;


# instance fields
.field public final synthetic f$0:Lcom/android/server/compos/IsolatedCompilationJobService;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/compos/IsolatedCompilationJobService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/compos/IsolatedCompilationJobService$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/compos/IsolatedCompilationJobService;

    return-void
.end method


# virtual methods
.method public final onCompletion(Landroid/app/job/JobParameters;Z)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/compos/IsolatedCompilationJobService$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/compos/IsolatedCompilationJobService;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/compos/IsolatedCompilationJobService;->onCompletion(Landroid/app/job/JobParameters;Z)V

    return-void
.end method
