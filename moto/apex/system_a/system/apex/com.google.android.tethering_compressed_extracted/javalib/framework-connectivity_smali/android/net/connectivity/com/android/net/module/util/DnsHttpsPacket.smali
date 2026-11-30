.class public Landroid/net/connectivity/com/android/net/module/util/DnsHttpsPacket;
.super Landroid/net/connectivity/com/android/net/module/util/DnsPacket;
.source "DnsHttpsPacket.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String;

.field public static final blacklist TYPE_HTTPS:I = 0x41


# instance fields
.field private final blacklist mHttpsRecords:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 41
    const-class v0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsPacket;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsPacket;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>([B)V
    .registers 8
    .param p1, "data"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;
        }
    .end annotation

    .line 53
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket;-><init>([B)V

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsPacket;->mHttpsRecords:Ljava/util/List;

    .line 55
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsPacket;->mHeader:Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsHeader;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsHeader;->getRecordCount(I)I

    move-result v0

    .line 56
    .local v0, "questionsCount":I
    const/4 v2, 0x1

    if-ne v0, v2, :cond_5f

    .line 60
    invoke-virtual {p0, v1}, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsPacket;->getRecords(I)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;

    iget v1, v1, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->nsType:I

    .line 61
    .local v1, "queryType":I
    const/16 v3, 0x41

    if-ne v1, v3, :cond_46

    .line 65
    invoke-virtual {p0, v2}, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsPacket;->getRecords(I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_45

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;

    .line 66
    .local v3, "record":Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;
    instance-of v4, v3, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;

    if-eqz v4, :cond_44

    .line 67
    move-object v4, v3

    check-cast v4, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;

    .line 68
    .local v4, "httpsRecord":Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;
    iget-object v5, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsPacket;->mHttpsRecords:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 70
    .end local v3    # "record":Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;
    .end local v4    # "httpsRecord":Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;
    :cond_44
    goto :goto_2c

    .line 71
    :cond_45
    return-void

    .line 62
    :cond_46
    new-instance v2, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unexpected query type: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 57
    .end local v1    # "queryType":I
    :cond_5f
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected question count: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public blacklist getAllRecords()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;",
            ">;"
        }
    .end annotation

    .line 79
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsPacket;->mHttpsRecords:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
