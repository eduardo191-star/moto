.class Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader$LabelEntry;
.super Ljava/lang/Object;
.source "MdnsPacketReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LabelEntry"
.end annotation


# instance fields
.field public final label:Ljava/lang/String;

.field public nextOffset:I


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 285
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 283
    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader$LabelEntry;->nextOffset:I

    .line 286
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacketReader$LabelEntry;->label:Ljava/lang/String;

    return-void
.end method
