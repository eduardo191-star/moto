.class public final synthetic Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump;

.field public final synthetic f$1:Ljava/io/FileDescriptor;

.field public final synthetic f$2:Ljava/io/PrintWriter;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump$$ExternalSyntheticLambda1;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump$$ExternalSyntheticLambda1;->f$1:Ljava/io/FileDescriptor;

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump$$ExternalSyntheticLambda1;->f$2:Ljava/io/PrintWriter;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump$$ExternalSyntheticLambda1;->f$0:Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump$$ExternalSyntheticLambda1;->f$1:Ljava/io/FileDescriptor;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump$$ExternalSyntheticLambda1;->f$2:Ljava/io/PrintWriter;

    invoke-static {v0, v1, p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump;->$r8$lambda$r2Dqf5wG04aA1XNOj6r3JJ52EC4(Landroid/net/connectivity/com/android/server/ConnectivityService$LocalPriorityDump;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;)V

    return-void
.end method
