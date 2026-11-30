.class public final synthetic Lcom/android/server/wifi/HostapdHalHidlImp$ServiceManagerDeathRecipient$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/HostapdHalHidlImp$ServiceManagerDeathRecipient;

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/HostapdHalHidlImp$ServiceManagerDeathRecipient;J)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/HostapdHalHidlImp$ServiceManagerDeathRecipient$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/HostapdHalHidlImp$ServiceManagerDeathRecipient;

    iput-wide p2, p0, Lcom/android/server/wifi/HostapdHalHidlImp$ServiceManagerDeathRecipient$$ExternalSyntheticLambda0;->f$1:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp$ServiceManagerDeathRecipient$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/HostapdHalHidlImp$ServiceManagerDeathRecipient;

    iget-wide v1, p0, Lcom/android/server/wifi/HostapdHalHidlImp$ServiceManagerDeathRecipient$$ExternalSyntheticLambda0;->f$1:J

    invoke-static {v0, v1, v2}, Lcom/android/server/wifi/HostapdHalHidlImp$ServiceManagerDeathRecipient;->$r8$lambda$Ar9LDu3P_YHD9ysYXQO_P-feIk0(Lcom/android/server/wifi/HostapdHalHidlImp$ServiceManagerDeathRecipient;J)V

    return-void
.end method
