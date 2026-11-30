.class Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpObject;
.super Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$Dumpable;
.source "DualDumpOutputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DumpObject"
.end annotation


# instance fields
.field private final mSubObjects:Ljava/util/LinkedHashMap;


# direct methods
.method private constructor <init>(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    .line 61
    invoke-direct {p0, p1, v0}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$Dumpable;-><init>(Ljava/lang/String;Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream-IA;)V

    .line 58
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpObject;->mSubObjects:Ljava/util/LinkedHashMap;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpObject;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/String;Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$Dumpable;)V
    .registers 5

    .line 104
    iget-object v0, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpObject;->mSubObjects:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    if-nez v0, :cond_15

    .line 107
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 108
    iget-object p0, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpObject;->mSubObjects:Ljava/util/LinkedHashMap;

    invoke-virtual {p0, p1, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    :cond_15
    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method print(Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;Z)V
    .registers 7

    if-eqz p2, :cond_19

    .line 67
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$Dumpable;->name:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "={"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_1e

    .line 69
    :cond_19
    const-string p2, "{"

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 71
    :goto_1e
    invoke-virtual {p1}, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->increaseIndent()Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;

    .line 73
    iget-object p0, p0, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$DumpObject;->mSubObjects:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_80

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/ArrayList;

    .line 74
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_49

    .line 77
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$Dumpable;

    invoke-virtual {p2, p1, v1}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$Dumpable;->print(Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;Z)V

    goto :goto_2b

    .line 79
    :cond_49
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$Dumpable;

    iget-object v3, v3, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$Dumpable;->name:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "=["

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 80
    invoke-virtual {p1}, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->increaseIndent()Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;

    move v1, v2

    :goto_69
    if-ge v1, v0, :cond_77

    .line 83
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$Dumpable;

    invoke-virtual {v3, p1, v2}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream$Dumpable;->print(Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_69

    .line 86
    :cond_77
    invoke-virtual {p1}, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->decreaseIndent()Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;

    .line 87
    const-string p2, "]"

    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_2b

    .line 91
    :cond_80
    invoke-virtual {p1}, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;->decreaseIndent()Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;

    .line 92
    const-string p0, "}"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method
