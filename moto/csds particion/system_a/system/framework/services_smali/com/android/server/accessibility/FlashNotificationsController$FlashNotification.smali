.class Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;
.super Ljava/lang/Object;
.source "FlashNotificationsController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/accessibility/FlashNotificationsController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "FlashNotification"
.end annotation


# instance fields
.field private final mColor:I

.field private final mDeathRecipient:Landroid/os/IBinder$DeathRecipient;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final mForceStartScreenFlash:Z

.field private final mOffDuration:I

.field private final mOnDuration:I

.field private mRepeat:I

.field private final mTag:Ljava/lang/String;

.field private final mToken:Landroid/os/IBinder;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final mType:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmColor(Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mColor:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmForceStartScreenFlash(Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mForceStartScreenFlash:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmOffDuration(Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mOffDuration:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmOnDuration(Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mOnDuration:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRepeat(Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mRepeat:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTag(Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mTag:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmType(Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mType:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmRepeat(Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mRepeat:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 10
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "type"    # I
    .param p3, "color"    # I

    .line 686
    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;-><init>(Ljava/lang/String;IILandroid/os/IBinder;Landroid/os/IBinder$DeathRecipient;)V

    .line 687
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILandroid/os/IBinder;Landroid/os/IBinder$DeathRecipient;)V
    .registers 8
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "type"    # I
    .param p3, "color"    # I
    .param p4, "token"    # Landroid/os/IBinder;
    .param p5, "deathRecipient"    # Landroid/os/IBinder$DeathRecipient;

    .line 690
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 691
    iput p2, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mType:I

    .line 692
    iput-object p1, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mTag:Ljava/lang/String;

    .line 693
    iput p3, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mColor:I

    .line 694
    iput-object p4, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mToken:Landroid/os/IBinder;

    .line 695
    iput-object p5, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    .line 697
    const/4 v0, 0x0

    packed-switch p2, :pswitch_data_3a

    .line 712
    const/16 v1, 0x15e

    iput v1, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mOnDuration:I

    .line 713
    const/16 v1, 0xfa

    iput v1, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mOffDuration:I

    .line 714
    const/4 v1, 0x2

    iput v1, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mRepeat:I

    .line 715
    iput-boolean v0, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mForceStartScreenFlash:Z

    goto :goto_38

    .line 705
    :pswitch_1f
    const/16 v0, 0x1388

    iput v0, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mOnDuration:I

    .line 706
    const/16 v0, 0x3e8

    iput v0, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mOffDuration:I

    .line 707
    const/4 v0, 0x1

    iput v0, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mRepeat:I

    .line 708
    iput-boolean v0, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mForceStartScreenFlash:Z

    .line 709
    goto :goto_38

    .line 699
    :pswitch_2d
    const/16 v1, 0x2bc

    iput v1, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mOnDuration:I

    .line 700
    iput v1, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mOffDuration:I

    .line 701
    iput v0, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mRepeat:I

    .line 702
    iput-boolean v0, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mForceStartScreenFlash:Z

    .line 703
    nop

    .line 718
    :goto_38
    return-void

    nop

    :pswitch_data_3a
    .packed-switch 0x2
        :pswitch_2d
        :pswitch_1f
    .end packed-switch
.end method

.method synthetic constructor <init>(Ljava/lang/String;IILandroid/os/IBinder;Landroid/os/IBinder$DeathRecipient;Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification-IA;)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;-><init>(Ljava/lang/String;IILandroid/os/IBinder;Landroid/os/IBinder$DeathRecipient;)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;IILcom/android/server/accessibility/FlashNotificationsController$FlashNotification-IA;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;-><init>(Ljava/lang/String;II)V

    return-void
.end method


# virtual methods
.method tryLinkToDeath()Z
    .registers 5

    .line 721
    iget-object v0, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mToken:Landroid/os/IBinder;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    if-nez v0, :cond_a

    :cond_9
    goto :goto_1c

    .line 724
    :cond_a
    :try_start_a
    iget-object v0, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mToken:Landroid/os/IBinder;

    iget-object v2, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    invoke-interface {v0, v2, v1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_11} :catch_13

    .line 725
    const/4 v0, 0x1

    return v0

    .line 726
    :catch_13
    move-exception v0

    .line 727
    .local v0, "e":Landroid/os/RemoteException;
    const-string v2, "FlashNotifController"

    const-string v3, "RemoteException"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 728
    return v1

    .line 721
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1c
    return v1
.end method

.method tryUnlinkToDeath()Z
    .registers 4

    .line 733
    iget-object v0, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mToken:Landroid/os/IBinder;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    if-nez v0, :cond_a

    :cond_9
    goto :goto_15

    .line 735
    :cond_a
    :try_start_a
    iget-object v0, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mToken:Landroid/os/IBinder;

    iget-object v2, p0, Lcom/android/server/accessibility/FlashNotificationsController$FlashNotification;->mDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    invoke-interface {v0, v2, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_11} :catch_13

    .line 736
    const/4 v0, 0x1

    return v0

    .line 737
    :catch_13
    move-exception v0

    .line 738
    .local v0, "ignored":Ljava/lang/Exception;
    return v1

    .line 733
    .end local v0    # "ignored":Ljava/lang/Exception;
    :goto_15
    return v1
.end method
