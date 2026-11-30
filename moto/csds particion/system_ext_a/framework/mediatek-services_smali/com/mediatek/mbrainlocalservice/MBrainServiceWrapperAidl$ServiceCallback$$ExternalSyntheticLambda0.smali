.class public final synthetic Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback;

.field public final synthetic f$1:Landroid/os/IBinder;


# direct methods
.method public synthetic constructor <init>(Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback;Landroid/os/IBinder;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback$$ExternalSyntheticLambda0;->f$0:Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback;

    iput-object p2, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback$$ExternalSyntheticLambda0;->f$1:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback$$ExternalSyntheticLambda0;->f$0:Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback;

    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback$$ExternalSyntheticLambda0;->f$1:Landroid/os/IBinder;

    invoke-static {v0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback;->$r8$lambda$fPBaHHPu-whrR00Ij0E1ByssRCw(Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl$ServiceCallback;Landroid/os/IBinder;)V

    return-void
.end method
