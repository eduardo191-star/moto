.class public Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/CallAndMessageControlAdapter;
.super Ljava/lang/Object;
.source "CallAndMessageControlAdapter.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 17
    const-class v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/CallAndMessageControlAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/CallAndMessageControlAdapter;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCustomPropertyName(I)Ljava/lang/String;
    .registers 4
    .param p1, "policy"    # I

    .line 20
    packed-switch p1, :pswitch_data_18

    .line 34
    sget-object v0, Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/CallAndMessageControlAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Could not recognize policy"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 35
    const/4 v0, 0x0

    return-object v0

    .line 32
    :pswitch_c
    const-string v0, "????"

    return-object v0

    .line 29
    :pswitch_f
    const-string v0, "???"

    return-object v0

    .line 26
    :pswitch_12
    const-string v0, "??"

    return-object v0

    .line 23
    :pswitch_15
    const-string v0, "?"

    return-object v0

    :pswitch_data_18
    .packed-switch 0x1
        :pswitch_15
        :pswitch_12
        :pswitch_f
        :pswitch_c
    .end packed-switch
.end method
