.class Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;
.super Ljava/lang/Object;
.source "SmsDispatchersController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/SmsDispatchersController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PendingRequest"
.end annotation


# static fields
.field public static final blacklist TYPE_DATA:I = 0x1

.field public static final blacklist TYPE_MULTIPART_TEXT:I = 0x3

.field public static final blacklist TYPE_RETRY_SMS:I = 0x4

.field public static final blacklist TYPE_TEXT:I = 0x2


# instance fields
.field public final blacklist callingPackage:Ljava/lang/String;

.field public final blacklist data:[B

.field public final blacklist deliveryIntents:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/app/PendingIntent;",
            ">;"
        }
    .end annotation
.end field

.field public final blacklist destAddr:Ljava/lang/String;

.field public final blacklist destPort:I

.field public final blacklist expectMore:Z

.field public final blacklist isForVvm:Z

.field public final blacklist messageId:J

.field public final blacklist messageUri:Landroid/net/Uri;

.field public final blacklist persistMessage:Z

.field public final blacklist priority:I

.field public final blacklist scAddr:Ljava/lang/String;

.field public final blacklist sentIntents:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/app/PendingIntent;",
            ">;"
        }
    .end annotation
.end field

.field public final blacklist skipShortCodeCheck:Z

.field public final blacklist texts:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final blacklist tracker:Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

.field public final blacklist type:I

.field public final blacklist validityPeriod:I


# direct methods
.method constructor blacklist <init>(ILcom/android/internal/telephony/SMSDispatcher$SmsTracker;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Z[BILjava/util/ArrayList;Landroid/net/Uri;ZIZIJZ)V
    .registers 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Landroid/app/PendingIntent;",
            ">;",
            "Ljava/util/ArrayList<",
            "Landroid/app/PendingIntent;",
            ">;Z[BI",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/net/Uri;",
            "ZIZIJZ)V"
        }
    .end annotation

    move-object v0, p0

    .line 249
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move v1, p1

    .line 250
    iput v1, v0, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->type:I

    move-object v1, p2

    .line 251
    iput-object v1, v0, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->tracker:Lcom/android/internal/telephony/SMSDispatcher$SmsTracker;

    move-object v1, p3

    .line 252
    iput-object v1, v0, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->callingPackage:Ljava/lang/String;

    move-object v1, p4

    .line 253
    iput-object v1, v0, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->destAddr:Ljava/lang/String;

    move-object v1, p5

    .line 254
    iput-object v1, v0, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->scAddr:Ljava/lang/String;

    move-object v1, p6

    .line 255
    iput-object v1, v0, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->sentIntents:Ljava/util/ArrayList;

    move-object v1, p7

    .line 256
    iput-object v1, v0, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->deliveryIntents:Ljava/util/ArrayList;

    move v1, p8

    .line 257
    iput-boolean v1, v0, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->isForVvm:Z

    move-object v1, p9

    .line 259
    iput-object v1, v0, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->data:[B

    move v1, p10

    .line 260
    iput v1, v0, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->destPort:I

    move-object v1, p11

    .line 262
    iput-object v1, v0, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->texts:Ljava/util/ArrayList;

    move-object v1, p12

    .line 263
    iput-object v1, v0, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->messageUri:Landroid/net/Uri;

    move/from16 v1, p13

    .line 264
    iput-boolean v1, v0, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->persistMessage:Z

    move/from16 v1, p14

    .line 265
    iput v1, v0, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->priority:I

    move/from16 v1, p15

    .line 266
    iput-boolean v1, v0, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->expectMore:Z

    move/from16 v1, p16

    .line 267
    iput v1, v0, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->validityPeriod:I

    move-wide/from16 v1, p17

    .line 268
    iput-wide v1, v0, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->messageId:J

    move/from16 v1, p19

    .line 269
    iput-boolean v1, v0, Lcom/android/internal/telephony/SmsDispatchersController$PendingRequest;->skipShortCodeCheck:Z

    return-void
.end method
