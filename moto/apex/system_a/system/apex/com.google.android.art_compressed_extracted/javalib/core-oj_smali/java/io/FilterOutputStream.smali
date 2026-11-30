.class public Ljava/io/FilterOutputStream;
.super Ljava/io/OutputStream;
.source "FilterOutputStream.java"


# instance fields
.field private final blacklist closeLock:Ljava/lang/Object;

.field private volatile blacklist closed:Z

.field protected whitelist test-api out:Ljava/io/OutputStream;


# direct methods
.method public constructor whitelist test-api <init>(Ljava/io/OutputStream;)V
    .registers 3
    .param p1, "out"    # Ljava/io/OutputStream;

    .line 69
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 58
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ljava/io/FilterOutputStream;->closeLock:Ljava/lang/Object;

    .line 70
    iput-object p1, p0, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    .line 71
    return-void
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 170
    iget-boolean v0, p0, Ljava/io/FilterOutputStream;->closed:Z

    if-eqz v0, :cond_5

    .line 171
    return-void

    .line 173
    :cond_5
    iget-object v0, p0, Ljava/io/FilterOutputStream;->closeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 174
    :try_start_8
    iget-boolean v1, p0, Ljava/io/FilterOutputStream;->closed:Z

    if-eqz v1, :cond_10

    .line 175
    monitor-exit v0

    return-void

    .line 178
    :catchall_e
    move-exception v1

    goto :goto_52

    .line 177
    :cond_10
    const/4 v1, 0x1

    iput-boolean v1, p0, Ljava/io/FilterOutputStream;->closed:Z

    .line 178
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_8 .. :try_end_14} :catchall_e

    .line 180
    const/4 v0, 0x0

    .line 182
    .local v0, "flushException":Ljava/lang/Throwable;
    :try_start_15
    invoke-virtual {p0}, Ljava/io/FilterOutputStream;->flush()V
    :try_end_18
    .catchall {:try_start_15 .. :try_end_18} :catchall_2f

    .line 187
    if-nez v0, :cond_20

    .line 188
    iget-object v1, p0, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    goto :goto_26

    .line 191
    :cond_20
    :try_start_20
    iget-object v1, p0, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_25
    .catchall {:try_start_20 .. :try_end_25} :catchall_27

    .line 205
    nop

    .line 208
    :goto_26
    return-void

    .line 192
    :catchall_27
    move-exception v1

    .line 194
    .local v1, "closeException":Ljava/lang/Throwable;
    nop

    .line 200
    if-eq v0, v1, :cond_2e

    .line 201
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 204
    :cond_2e
    throw v1

    .line 183
    .end local v1    # "closeException":Ljava/lang/Throwable;
    :catchall_2f
    move-exception v1

    .line 184
    .local v1, "e":Ljava/lang/Throwable;
    move-object v0, v1

    .line 185
    nop

    .end local v0    # "flushException":Ljava/lang/Throwable;
    .end local p0    # "this":Ljava/io/FilterOutputStream;
    :try_start_32
    throw v1
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_33

    .line 187
    .end local v1    # "e":Ljava/lang/Throwable;
    .restart local v0    # "flushException":Ljava/lang/Throwable;
    .restart local p0    # "this":Ljava/io/FilterOutputStream;
    :catchall_33
    move-exception v1

    .line 191
    :try_start_34
    iget-object v2, p0, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_39
    .catchall {:try_start_34 .. :try_end_39} :catchall_3b

    .line 205
    nop

    .line 207
    throw v1

    .line 192
    :catchall_3b
    move-exception v1

    .line 194
    .local v1, "closeException":Ljava/lang/Throwable;
    instance-of v2, v0, Ljava/lang/ThreadDeath;

    if-eqz v2, :cond_44

    instance-of v2, v1, Ljava/lang/ThreadDeath;

    if-eqz v2, :cond_45

    :cond_44
    goto :goto_4c

    .line 196
    :cond_45
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 197
    move-object v2, v0

    check-cast v2, Ljava/lang/ThreadDeath;

    throw v2

    .line 200
    :goto_4c
    if-eq v0, v1, :cond_51

    .line 201
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 204
    :cond_51
    throw v1

    .line 178
    .end local v0    # "flushException":Ljava/lang/Throwable;
    .end local v1    # "closeException":Ljava/lang/Throwable;
    :goto_52
    :try_start_52
    monitor-exit v0
    :try_end_53
    .catchall {:try_start_52 .. :try_end_53} :catchall_e

    throw v1
.end method

.method public whitelist test-api flush()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 153
    iget-object v0, p0, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 154
    return-void
.end method

.method public whitelist test-api write(I)V
    .registers 3
    .param p1, "b"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 87
    iget-object v0, p0, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 88
    return-void
.end method

.method public whitelist test-api write([B)V
    .registers 4
    .param p1, "b"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 108
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Ljava/io/FilterOutputStream;->write([BII)V

    .line 109
    return-void
.end method

.method public whitelist test-api write([BII)V
    .registers 7
    .param p1, "b"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 133
    or-int v0, p2, p3

    array-length v1, p1

    add-int v2, p3, p2

    sub-int/2addr v1, v2

    or-int/2addr v0, v1

    add-int v1, p2, p3

    or-int/2addr v0, v1

    if-ltz v0, :cond_1b

    .line 136
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_d
    if-ge v0, p3, :cond_19

    .line 137
    add-int v1, p2, v0

    aget-byte v1, p1, v1

    invoke-virtual {p0, v1}, Ljava/io/FilterOutputStream;->write(I)V

    .line 136
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    :cond_19
    nop

    .line 139
    .end local v0    # "i":I
    return-void

    .line 134
    :cond_1b
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0
.end method
