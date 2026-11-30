.class public Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;
.super Landroid/telephony/data/QualifiedNetworksService$NetworkAvailabilityProvider;
.source "MtkQualifiedNetworksService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MtkNetworkAvailabilityProvider"
.end annotation


# static fields
.field private static final blacklist DBG:Z = true

.field private static final blacklist MD_NW_TYPE_CELLULAR:I = 0x1

.field private static final blacklist MD_NW_TYPE_IWLAN:I = 0x2

.field private static final blacklist MD_NW_TYPE_UNKNOWN:I


# instance fields
.field private final blacklist mHandler:Landroid/os/Handler;

.field private final blacklist mHandlerThread:Landroid/os/HandlerThread;

.field private final blacklist mLooper:Landroid/os/Looper;

.field private final blacklist mPhone:Lcom/android/internal/telephony/Phone;

.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;I)V
    .registers 7
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;
    .param p2, "slotIndex"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 82
    iput-object p1, p0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;->this$0:Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;

    .line 83
    invoke-direct {p0, p1, p2}, Landroid/telephony/data/QualifiedNetworksService$NetworkAvailabilityProvider;-><init>(Landroid/telephony/data/QualifiedNetworksService;I)V

    .line 85
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;->getSlotIndex()I

    move-result v0

    invoke-static {v0}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 87
    new-instance v0, Landroid/os/HandlerThread;

    const-class v1, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;

    .line 88
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;->mHandlerThread:Landroid/os/HandlerThread;

    .line 89
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 90
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;->mLooper:Landroid/os/Looper;

    .line 91
    new-instance v0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider$1;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;->mLooper:Landroid/os/Looper;

    invoke-direct {v0, p0, v1, p1}, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider$1;-><init>(Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;Landroid/os/Looper;Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;->mHandler:Landroid/os/Handler;

    .line 128
    const-string v0, "Register for qualified networks changed."

    invoke-static {p1, v0}, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;Ljava/lang/String;)V

    .line 130
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v0, v0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    instance-of v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;

    if-eqz v0, :cond_4d

    .line 131
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v0, v0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForQualifiedNetworkTypesChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    goto :goto_52

    .line 134
    :cond_4d
    const-string v0, "Constructor: mPhone.mCi is not instanceof MTKRIL!"

    invoke-static {p1, v0}, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;->-$$Nest$mloge(Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;Ljava/lang/String;)V

    .line 136
    :goto_52
    return-void
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 3

    .line 144
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v0, v0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    instance-of v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;

    if-eqz v0, :cond_14

    .line 145
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v0, v0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unregisterForQualifiedNetworkTypesChanged(Landroid/os/Handler;)V

    goto :goto_1b

    .line 147
    :cond_14
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;->this$0:Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;

    const-string v1, "close(): mPhone.mCi is not instanceof MTKRIL!"

    invoke-static {v0, v1}, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;->-$$Nest$mloge(Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService;Ljava/lang/String;)V

    .line 150
    :goto_1b
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkQualifiedNetworksService$MtkNetworkAvailabilityProvider;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    .line 151
    return-void
.end method

.method public blacklist converNetworkType(I)I
    .registers 3
    .param p1, "mdReportType"    # I

    .line 154
    const/4 v0, 0x0

    .line 155
    .local v0, "type":I
    packed-switch p1, :pswitch_data_c

    .line 163
    const/4 v0, 0x0

    goto :goto_a

    .line 160
    :pswitch_6
    const/4 v0, 0x5

    .line 161
    goto :goto_a

    .line 157
    :pswitch_8
    const/4 v0, 0x3

    .line 158
    nop

    .line 166
    :goto_a
    return v0

    nop

    :pswitch_data_c
    .packed-switch 0x1
        :pswitch_8
        :pswitch_6
    .end packed-switch
.end method
