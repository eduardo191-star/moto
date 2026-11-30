.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;
.super Ljava/io/IOException;
.source "MdnsPacket.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ParseException"
.end annotation


# instance fields
.field public final code:I


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    .line 73
    invoke-direct {p0, p2, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 74
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket$ParseException;->code:I

    return-void
.end method
