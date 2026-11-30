.class public final Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;
.super Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;
.source "FlagValue.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/net/httpflags/FlagValueOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<",
        "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;",
        "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;",
        ">;",
        "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValueOrBuilder;"
    }
.end annotation


# direct methods
.method private constructor blacklist <init>()V
    .registers 2

    .line 1871
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->-$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)V

    .line 1872
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue-IA;)V
    .registers 2

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist addAllConstrainedValues(Ljava/lang/Iterable;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;",
            ">;)",
            "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;"
        }
    .end annotation

    .line 2016
    .local p1, "values":Ljava/lang/Iterable;, "Ljava/lang/Iterable<+Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;->copyOnWrite()V

    .line 2017
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->-$$Nest$maddAllConstrainedValues(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;Ljava/lang/Iterable;)V

    .line 2018
    return-object p0
.end method

.method public blacklist addConstrainedValues(ILandroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;
    .registers 5
    .param p1, "index"    # I
    .param p2, "builderForValue"    # Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;

    .line 2000
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;->copyOnWrite()V

    .line 2001
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    .line 2002
    invoke-virtual {p2}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->build()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    .line 2001
    invoke-static {v0, p1, v1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->-$$Nest$maddConstrainedValues(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;ILandroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V

    .line 2003
    return-object p0
.end method

.method public blacklist addConstrainedValues(ILandroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;
    .registers 4
    .param p1, "index"    # I
    .param p2, "value"    # Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    .line 1970
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;->copyOnWrite()V

    .line 1971
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-static {v0, p1, p2}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->-$$Nest$maddConstrainedValues(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;ILandroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V

    .line 1972
    return-object p0
.end method

.method public blacklist addConstrainedValues(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;
    .registers 4
    .param p1, "builderForValue"    # Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;

    .line 1985
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;->copyOnWrite()V

    .line 1986
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-virtual {p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->build()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->-$$Nest$maddConstrainedValues(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V

    .line 1987
    return-object p0
.end method

.method public blacklist addConstrainedValues(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    .line 1955
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;->copyOnWrite()V

    .line 1956
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->-$$Nest$maddConstrainedValues(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V

    .line 1957
    return-object p0
.end method

.method public blacklist clearConstrainedValues()Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;
    .registers 2

    .line 2030
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;->copyOnWrite()V

    .line 2031
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->-$$Nest$mclearConstrainedValues(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;)V

    .line 2032
    return-object p0
.end method

.method public blacklist getConstrainedValues(I)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;
    .registers 3
    .param p1, "index"    # I

    .line 1912
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->getConstrainedValues(I)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getConstrainedValuesCount()I
    .registers 2

    .line 1900
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->getConstrainedValuesCount()I

    move-result v0

    return v0
.end method

.method public blacklist getConstrainedValuesList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;",
            ">;"
        }
    .end annotation

    .line 1886
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    .line 1887
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->getConstrainedValuesList()Ljava/util/List;

    move-result-object v0

    .line 1886
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public blacklist removeConstrainedValues(I)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;
    .registers 3
    .param p1, "index"    # I

    .line 2044
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;->copyOnWrite()V

    .line 2045
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->-$$Nest$mremoveConstrainedValues(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;I)V

    .line 2046
    return-object p0
.end method

.method public blacklist setConstrainedValues(ILandroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;
    .registers 5
    .param p1, "index"    # I
    .param p2, "builderForValue"    # Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;

    .line 1940
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;->copyOnWrite()V

    .line 1941
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    .line 1942
    invoke-virtual {p2}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->build()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    .line 1941
    invoke-static {v0, p1, v1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->-$$Nest$msetConstrainedValues(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;ILandroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V

    .line 1943
    return-object p0
.end method

.method public blacklist setConstrainedValues(ILandroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;
    .registers 4
    .param p1, "index"    # I
    .param p2, "value"    # Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    .line 1925
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;->copyOnWrite()V

    .line 1926
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;

    invoke-static {v0, p1, p2}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;->-$$Nest$msetConstrainedValues(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue;ILandroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V

    .line 1927
    return-object p0
.end method
