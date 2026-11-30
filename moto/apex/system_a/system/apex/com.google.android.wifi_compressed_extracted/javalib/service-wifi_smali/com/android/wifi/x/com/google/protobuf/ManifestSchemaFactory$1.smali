.class Lcom/android/wifi/x/com/google/protobuf/ManifestSchemaFactory$1;
.super Ljava/lang/Object;
.source "ManifestSchemaFactory.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/MessageInfoFactory;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isSupported(Ljava/lang/Class;)Z
    .registers 2

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public messageInfoFor(Ljava/lang/Class;)Lcom/android/wifi/x/com/google/protobuf/MessageInfo;
    .registers 2

    .line 123
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "This should never be called."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
