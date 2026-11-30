.class public final synthetic Landroid/uwb/timesync/CccDkTimeSync$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic blacklist f$0:Landroid/uwb/timesync/CccDkTimeSync$ConnectionCallback;


# direct methods
.method public synthetic constructor blacklist <init>(Landroid/uwb/timesync/CccDkTimeSync$ConnectionCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/uwb/timesync/CccDkTimeSync$1$$ExternalSyntheticLambda0;->f$0:Landroid/uwb/timesync/CccDkTimeSync$ConnectionCallback;

    return-void
.end method


# virtual methods
.method public final whitelist test-api run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/uwb/timesync/CccDkTimeSync$1$$ExternalSyntheticLambda0;->f$0:Landroid/uwb/timesync/CccDkTimeSync$ConnectionCallback;

    invoke-static {v0}, Landroid/uwb/timesync/CccDkTimeSync$1;->lambda$onServiceDisconnected$1(Landroid/uwb/timesync/CccDkTimeSync$ConnectionCallback;)V

    return-void
.end method
