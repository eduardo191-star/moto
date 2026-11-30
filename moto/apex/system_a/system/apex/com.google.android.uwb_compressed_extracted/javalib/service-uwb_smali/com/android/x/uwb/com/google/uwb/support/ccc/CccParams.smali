.class public abstract Lcom/android/x/uwb/com/google/uwb/support/ccc/CccParams;
.super Lcom/android/x/uwb/com/google/uwb/support/base/Params;
.source "CccParams.java"


# static fields
.field public static final PROTOCOL_VERSION_1_0:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 49
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;-><init>(II)V

    sput-object v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccParams;->PROTOCOL_VERSION_1_0:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;-><init>()V

    return-void
.end method

.method public static isCorrectProtocol(Landroid/os/PersistableBundle;)Z
    .registers 2

    .line 42
    const-string v0, "ccc"

    invoke-static {p0, v0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->isProtocol(Landroid/os/PersistableBundle;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static isCorrectProtocol(Ljava/lang/String;)Z
    .registers 2

    .line 46
    const-string v0, "ccc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final getProtocolName()Ljava/lang/String;
    .registers 1

    .line 38
    const-string p0, "ccc"

    return-object p0
.end method
