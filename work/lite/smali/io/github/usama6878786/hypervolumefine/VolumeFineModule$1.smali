.class Lio/github/usama6878786/hypervolumefine/VolumeFineModule$1;
.super Landroid/content/BroadcastReceiver;
.source "VolumeFineModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->doRegisterConfigReceiver()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/usama6878786/hypervolumefine/VolumeFineModule;


# direct methods
.method constructor <init>(Lio/github/usama6878786/hypervolumefine/VolumeFineModule;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 202
    iput-object p1, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$1;->this$0:Lio/github/usama6878786/hypervolumefine/VolumeFineModule;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    .line 206
    const-string p1, "VolumeFine"

    const/4 v0, 0x5

    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    if-lt v1, v2, :cond_0

    const-string v1, "io.github.usama6878786.hypervolumefine"

    invoke-virtual {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$1;->getSentFromPackage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 207
    iget-object p2, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$1;->this$0:Lio/github/usama6878786/hypervolumefine/VolumeFineModule;

    const-string v1, "ignored config broadcast from untrusted sender"

    invoke-virtual {p2, v0, p1, v1}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 210
    :cond_0
    iget-object v1, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$1;->this$0:Lio/github/usama6878786/hypervolumefine/VolumeFineModule;

    invoke-static {v1, p2}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->-$$Nest$mpersist(Lio/github/usama6878786/hypervolumefine/VolumeFineModule;Landroid/content/Intent;)Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-virtual {p0}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$1;->isOrderedBroadcast()Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 p2, -0x1

    .line 211
    invoke-virtual {p0, p2}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$1;->setResultCode(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p2

    .line 214
    iget-object v1, p0, Lio/github/usama6878786/hypervolumefine/VolumeFineModule$1;->this$0:Lio/github/usama6878786/hypervolumefine/VolumeFineModule;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "apply config broadcast failed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, v0, p1, p2}, Lio/github/usama6878786/hypervolumefine/VolumeFineModule;->log(ILjava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method
