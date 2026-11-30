.class public final synthetic Lcom/android/server/uwb/UwbServiceImpl$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/uwb/UwbServiceCore$InitializationFailureListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/uwb/UwbServiceImpl;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/uwb/UwbServiceImpl;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/UwbServiceImpl$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/uwb/UwbServiceImpl;

    return-void
.end method


# virtual methods
.method public final onFailure()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceImpl$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/uwb/UwbServiceImpl;

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceImpl;->$r8$lambda$4M0lOI1vbUtWuROvewFDfyKXLhw(Lcom/android/server/uwb/UwbServiceImpl;)V

    return-void
.end method
