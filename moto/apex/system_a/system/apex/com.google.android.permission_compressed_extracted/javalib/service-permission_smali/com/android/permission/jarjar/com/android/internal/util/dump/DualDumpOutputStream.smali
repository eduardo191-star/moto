.class public Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;
.super Ljava/lang/Object;
.source "DualDumpOutputStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpObject;,
        Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpField;,
        Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$Dumpable;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "DualDumpOutputStream"


# instance fields
.field private final mDumpObjects:Ljava/util/LinkedList;

.field private final mIpw:Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;

.field private final mProtoStream:Landroid/util/proto/ProtoOutputStream;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/util/proto/ProtoOutputStream;)V
    .registers 3

    .line 138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->mDumpObjects:Ljava/util/LinkedList;

    .line 139
    iput-object p1, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->mProtoStream:Landroid/util/proto/ProtoOutputStream;

    const/4 p1, 0x0

    .line 140
    iput-object p1, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->mIpw:Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;

    return-void
.end method

.method public constructor <init>(Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;)V
    .registers 4

    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->mDumpObjects:Ljava/util/LinkedList;

    const/4 v1, 0x0

    .line 149
    iput-object v1, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->mProtoStream:Landroid/util/proto/ProtoOutputStream;

    .line 150
    iput-object p1, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->mIpw:Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;

    .line 153
    new-instance p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpObject;

    invoke-direct {p0, v1, v1}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpObject;-><init>(Ljava/lang/String;Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream-IA;)V

    invoke-virtual {v0, p0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public end(J)V
    .registers 5

    .line 224
    iget-object v0, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->mProtoStream:Landroid/util/proto/ProtoOutputStream;

    if-eqz v0, :cond_8

    .line 225
    invoke-virtual {v0, p1, p2}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    return-void

    .line 227
    :cond_8
    iget-object v0, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->mDumpObjects:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    int-to-long v0, v0

    cmp-long p1, v0, p1

    if-eqz p1, :cond_48

    .line 228
    sget-object p1, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->LOG_TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Unexpected token for ending "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->mDumpObjects:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpObject;

    iget-object v0, v0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$Dumpable;->name:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " at "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 229
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 228
    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    :cond_48
    iget-object p0, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->mDumpObjects:Ljava/util/LinkedList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    return-void
.end method

.method public flush()V
    .registers 4

    .line 236
    iget-object v0, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->mProtoStream:Landroid/util/proto/ProtoOutputStream;

    if-eqz v0, :cond_8

    .line 237
    invoke-virtual {v0}, Landroid/util/proto/ProtoOutputStream;->flush()V

    return-void

    .line 239
    :cond_8
    iget-object v0, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->mDumpObjects:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2f

    .line 240
    iget-object v0, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->mDumpObjects:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpObject;

    iget-object v1, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->mIpw:Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpObject;->print(Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;Z)V

    .line 243
    iget-object v0, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->mDumpObjects:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    .line 244
    iget-object v0, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->mDumpObjects:Ljava/util/LinkedList;

    new-instance v1, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpObject;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpObject;-><init>(Ljava/lang/String;Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream-IA;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 247
    :cond_2f
    iget-object p0, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->mIpw:Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;

    invoke-virtual {p0}, Ljava/io/PrintWriter;->flush()V

    return-void
.end method

.method public start(Ljava/lang/String;J)J
    .registers 5

    .line 213
    iget-object v0, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->mProtoStream:Landroid/util/proto/ProtoOutputStream;

    if-eqz v0, :cond_9

    .line 214
    invoke-virtual {v0, p2, p3}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide p0

    return-wide p0

    .line 216
    :cond_9
    new-instance p2, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpObject;

    const/4 p3, 0x0

    invoke-direct {p2, p1, p3}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpObject;-><init>(Ljava/lang/String;Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream-IA;)V

    .line 217
    iget-object p3, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->mDumpObjects:Ljava/util/LinkedList;

    invoke-virtual {p3}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpObject;

    invoke-virtual {p3, p1, p2}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpObject;->add(Ljava/lang/String;Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$Dumpable;)V

    .line 218
    iget-object p0, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->mDumpObjects:Ljava/util/LinkedList;

    invoke-virtual {p0, p2}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    .line 219
    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    int-to-long p0, p0

    return-wide p0
.end method

.method public write(Ljava/lang/String;JI)V
    .registers 6

    .line 173
    iget-object v0, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->mProtoStream:Landroid/util/proto/ProtoOutputStream;

    if-eqz v0, :cond_8

    .line 174
    invoke-virtual {v0, p2, p3, p4}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    return-void

    .line 176
    :cond_8
    iget-object p0, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->mDumpObjects:Ljava/util/LinkedList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpObject;

    new-instance p2, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpField;

    invoke-static {p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    const/4 p4, 0x0

    invoke-direct {p2, p1, p3, p4}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpField;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream-IA;)V

    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpObject;->add(Ljava/lang/String;Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$Dumpable;)V

    return-void
.end method

.method public write(Ljava/lang/String;JLjava/lang/String;)V
    .registers 6

    .line 205
    iget-object v0, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->mProtoStream:Landroid/util/proto/ProtoOutputStream;

    if-eqz v0, :cond_8

    .line 206
    invoke-virtual {v0, p2, p3, p4}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    return-void

    .line 208
    :cond_8
    iget-object p0, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->mDumpObjects:Ljava/util/LinkedList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpObject;

    new-instance p2, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpField;

    invoke-static {p4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    const/4 p4, 0x0

    invoke-direct {p2, p1, p3, p4}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpField;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream-IA;)V

    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpObject;->add(Ljava/lang/String;Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$Dumpable;)V

    return-void
.end method

.method public write(Ljava/lang/String;JZ)V
    .registers 6

    .line 165
    iget-object v0, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->mProtoStream:Landroid/util/proto/ProtoOutputStream;

    if-eqz v0, :cond_8

    .line 166
    invoke-virtual {v0, p2, p3, p4}, Landroid/util/proto/ProtoOutputStream;->write(JZ)V

    return-void

    .line 168
    :cond_8
    iget-object p0, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->mDumpObjects:Ljava/util/LinkedList;

    invoke-virtual {p0}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpObject;

    new-instance p2, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpField;

    invoke-static {p4}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p3

    const/4 p4, 0x0

    invoke-direct {p2, p1, p3, p4}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpField;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream-IA;)V

    invoke-virtual {p0, p1, p2}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpObject;->add(Ljava/lang/String;Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$Dumpable;)V

    return-void
.end method
