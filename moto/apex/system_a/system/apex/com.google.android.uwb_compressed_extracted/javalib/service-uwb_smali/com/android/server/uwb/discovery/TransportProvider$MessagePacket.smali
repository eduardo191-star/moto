.class public Lcom/android/server/uwb/discovery/TransportProvider$MessagePacket;
.super Ljava/lang/Object;
.source "TransportProvider.java"


# instance fields
.field public messageBytes:Ljava/nio/ByteBuffer;

.field public final secid:I


# direct methods
.method public constructor <init>(ILjava/nio/ByteBuffer;)V
    .registers 3

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    iput p1, p0, Lcom/android/server/uwb/discovery/TransportProvider$MessagePacket;->secid:I

    .line 95
    iput-object p2, p0, Lcom/android/server/uwb/discovery/TransportProvider$MessagePacket;->messageBytes:Ljava/nio/ByteBuffer;

    return-void
.end method
