.class final Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;
.super Ljava/lang/Object;
.source "NPMFastSwitch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ListenerThreadRequest"
.end annotation


# instance fields
.field public blacklist argument:Ljava/lang/Object;

.field public blacklist result:I

.field public blacklist ret:Ljava/lang/Object;


# direct methods
.method public constructor blacklist <init>(Ljava/lang/Object;)V
    .registers 3
    .param p1, "argument"    # Ljava/lang/Object;

    .line 367
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 365
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;->result:I

    .line 368
    iput-object p1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;->argument:Ljava/lang/Object;

    .line 369
    return-void
.end method
