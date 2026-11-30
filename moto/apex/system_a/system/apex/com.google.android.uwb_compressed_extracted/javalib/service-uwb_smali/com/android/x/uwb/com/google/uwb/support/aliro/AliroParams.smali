.class public abstract Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;
.super Lcom/android/x/uwb/com/google/uwb/support/base/Params;
.source "AliroParams.java"


# static fields
.field public static final PROTOCOL_VERSION_1_0:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 53
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;-><init>(II)V

    sput-object v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;->PROTOCOL_VERSION_1_0:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;-><init>()V

    return-void
.end method

.method public static isCorrectProtocol(Landroid/os/PersistableBundle;)Z
    .registers 2

    .line 46
    const-string v0, "aliro"

    invoke-static {p0, v0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->isProtocol(Landroid/os/PersistableBundle;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static isCorrectProtocol(Ljava/lang/String;)Z
    .registers 2

    .line 50
    const-string v0, "aliro"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final getProtocolName()Ljava/lang/String;
    .registers 1

    .line 42
    const-string p0, "aliro"

    return-object p0
.end method
