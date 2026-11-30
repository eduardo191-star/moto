.class public abstract Lcom/android/server/adservices/data/topics/TopicsTables;
.super Ljava/lang/Object;
.source "TopicsTables.java"


# static fields
.field public static final CREATE_STATEMENTS:Ljava/util/List;

.field public static final CREATE_TABLE_BLOCKED_TOPICS:Ljava/lang/String; = "CREATE TABLE blocked_topics(_id INTEGER PRIMARY KEY, user INTEGER, taxonomy_version INTEGER, topic INTEGER)"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 64
    const-string v0, "CREATE TABLE blocked_topics(_id INTEGER PRIMARY KEY, user INTEGER, taxonomy_version INTEGER, topic INTEGER)"

    invoke-static {v0}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/android/server/adservices/data/topics/TopicsTables;->CREATE_STATEMENTS:Ljava/util/List;

    return-void
.end method
