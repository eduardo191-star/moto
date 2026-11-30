.class public final synthetic Landroid/net/connectivity/com/android/server/net/IpConfigStore$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/net/connectivity/com/android/server/net/DelayedDiskWrite$Writer;


# instance fields
.field public final synthetic f$0:Landroid/util/ArrayMap;


# direct methods
.method public synthetic constructor <init>(Landroid/util/ArrayMap;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/IpConfigStore$$ExternalSyntheticLambda0;->f$0:Landroid/util/ArrayMap;

    return-void
.end method


# virtual methods
.method public final onWriteCalled(Ljava/io/DataOutputStream;)V
    .registers 2

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/IpConfigStore$$ExternalSyntheticLambda0;->f$0:Landroid/util/ArrayMap;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/net/IpConfigStore;->$r8$lambda$jSEsHsQQLIBA2R_jwflWxD910tc(Landroid/util/ArrayMap;Ljava/io/DataOutputStream;)V

    return-void
.end method
