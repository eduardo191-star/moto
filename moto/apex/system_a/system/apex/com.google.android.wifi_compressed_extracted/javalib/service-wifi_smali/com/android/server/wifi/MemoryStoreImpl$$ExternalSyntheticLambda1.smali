.class public final synthetic Lcom/android/server/wifi/MemoryStoreImpl$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/wifi/x/android/net/ipmemorystore/OnDeleteStatusListener;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/MemoryStoreImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onComplete(Lcom/android/wifi/x/android/net/ipmemorystore/Status;I)V
    .registers 3

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/MemoryStoreImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/MemoryStoreImpl;->$r8$lambda$tecXZuRiedpnT8imt3iNcL8jbxE(Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/Status;I)V

    return-void
.end method
