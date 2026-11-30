.class public final synthetic Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$1;

.field public final synthetic f$1:Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;

.field public final synthetic f$2:[Landroid/net/wifi/aware/MacAddrMapping;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$1;Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;[Landroid/net/wifi/aware/MacAddrMapping;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$1$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$1;

    iput-object p2, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$1$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;

    iput-object p3, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$1$$ExternalSyntheticLambda0;->f$2:[Landroid/net/wifi/aware/MacAddrMapping;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$1$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$1;

    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$1$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;

    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$1$$ExternalSyntheticLambda0;->f$2:[Landroid/net/wifi/aware/MacAddrMapping;

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$1;->$r8$lambda$K223QWuzgLT71KQ5thj_5FRcrYM(Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$1;Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;[Landroid/net/wifi/aware/MacAddrMapping;)V

    return-void
.end method
