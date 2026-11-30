.class public final synthetic Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hal/WifiNanIface;

.field public final synthetic f$1:S

.field public final synthetic f$10:Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;

.field public final synthetic f$2:Landroid/net/wifi/aware/ConfigRequest;

.field public final synthetic f$3:Z

.field public final synthetic f$4:Z

.field public final synthetic f$5:Z

.field public final synthetic f$6:Z

.field public final synthetic f$7:I

.field public final synthetic f$8:I

.field public final synthetic f$9:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hal/WifiNanIface;SLandroid/net/wifi/aware/ConfigRequest;ZZZZIIILcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)V
    .registers 12

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/wifi/hal/WifiNanIface;

    iput-short p2, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda14;->f$1:S

    iput-object p3, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda14;->f$2:Landroid/net/wifi/aware/ConfigRequest;

    iput-boolean p4, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda14;->f$3:Z

    iput-boolean p5, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda14;->f$4:Z

    iput-boolean p6, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda14;->f$5:Z

    iput-boolean p7, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda14;->f$6:Z

    iput p8, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda14;->f$7:I

    iput p9, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda14;->f$8:I

    iput p10, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda14;->f$9:I

    iput-object p11, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda14;->f$10:Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 12

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/wifi/hal/WifiNanIface;

    iget-short v1, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda14;->f$1:S

    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda14;->f$2:Landroid/net/wifi/aware/ConfigRequest;

    iget-boolean v3, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda14;->f$3:Z

    iget-boolean v4, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda14;->f$4:Z

    iget-boolean v5, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda14;->f$5:Z

    iget-boolean v6, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda14;->f$6:Z

    iget v7, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda14;->f$7:I

    iget v8, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda14;->f$8:I

    iget v9, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda14;->f$9:I

    iget-object v10, p0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda14;->f$10:Lcom/android/server/wifi/hal/WifiNanIface$PowerParameters;

    invoke-static/range {v0 .. v10}, Lcom/android/server/wifi/hal/WifiNanIface;->$r8$lambda$kp8g2ymaVfOgKqg-BFdCQ_9Fdck(Lcom/android/server/wifi/hal/WifiNanIface;SLandroid/net/wifi/aware/ConfigRequest;ZZZZIIILcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
