.class public final enum Lcom/log/handler/LogHandlerUtils$ModemLogStatus;
.super Ljava/lang/Enum;
.source "LogHandlerUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/log/handler/LogHandlerUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ModemLogStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/log/handler/LogHandlerUtils$ModemLogStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

.field public static final enum COPYING:Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

.field public static final enum PAUSE:Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

.field public static final enum POLLING:Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

.field public static final enum RUNNING:Lcom/log/handler/LogHandlerUtils$ModemLogStatus;


# instance fields
.field private mId:I


# direct methods
.method private static synthetic $values()[Lcom/log/handler/LogHandlerUtils$ModemLogStatus;
    .registers 4

    .line 290
    sget-object v0, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;->PAUSE:Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

    sget-object v1, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;->RUNNING:Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

    sget-object v2, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;->POLLING:Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

    sget-object v3, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;->COPYING:Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

    filled-new-array {v0, v1, v2, v3}, [Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 291
    new-instance v0, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

    const-string v1, "PAUSE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;->PAUSE:Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

    new-instance v0, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

    const-string v1, "RUNNING"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;->RUNNING:Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

    new-instance v0, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

    const-string v1, "POLLING"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;->POLLING:Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

    new-instance v0, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

    const-string v1, "COPYING"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;->COPYING:Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

    .line 290
    invoke-static {}, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;->$values()[Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

    move-result-object v0

    sput-object v0, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;->$VALUES:[Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .param p3, "id"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 294
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 295
    iput p3, p0, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;->mId:I

    .line 296
    return-void
.end method

.method public static getModemLogStatusById(I)Lcom/log/handler/LogHandlerUtils$ModemLogStatus;
    .registers 2
    .param p0, "id"    # I

    .line 304
    packed-switch p0, :pswitch_data_12

    .line 314
    sget-object v0, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;->PAUSE:Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

    return-object v0

    .line 312
    :pswitch_6
    sget-object v0, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;->COPYING:Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

    return-object v0

    .line 310
    :pswitch_9
    sget-object v0, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;->POLLING:Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

    return-object v0

    .line 308
    :pswitch_c
    sget-object v0, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;->RUNNING:Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

    return-object v0

    .line 306
    :pswitch_f
    sget-object v0, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;->PAUSE:Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

    return-object v0

    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_f
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/log/handler/LogHandlerUtils$ModemLogStatus;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 290
    const-class v0, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

    return-object v0
.end method

.method public static values()[Lcom/log/handler/LogHandlerUtils$ModemLogStatus;
    .registers 1

    .line 290
    sget-object v0, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;->$VALUES:[Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

    invoke-virtual {v0}, [Lcom/log/handler/LogHandlerUtils$ModemLogStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/log/handler/LogHandlerUtils$ModemLogStatus;

    return-object v0
.end method


# virtual methods
.method public getId()I
    .registers 2

    .line 319
    iget v0, p0, Lcom/log/handler/LogHandlerUtils$ModemLogStatus;->mId:I

    return v0
.end method
