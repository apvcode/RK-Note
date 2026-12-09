.class public final Lrk/mcp/McpService;
.super Landroid/app/Service;
.source "McpService.java"


# static fields
.field static final CHANNEL:Ljava/lang/String; = "rk_mcp_server"

.field static final NOTIFICATION_ID:I = 0xbace

.field private static volatile running:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method private channel()Landroid/app/NotificationChannel;
    .registers 5

    .line 115
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "MCP-\u0441\u0435\u0440\u0432\u0435\u0440"

    const/4 v2, 0x2

    const-string v3, "rk_mcp_server"

    invoke-direct {v0, v3, v1, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 116
    const-string v1, "\u0421\u0435\u0440\u0432\u0435\u0440 \u0434\u043b\u044f \u0430\u0441\u0441\u0438\u0441\u0442\u0435\u043d\u0442\u0430 devx. \u0420\u0430\u0431\u043e\u0442\u0430\u0435\u0442, \u043f\u043e\u043a\u0430 \u0432\u043a\u043b\u044e\u0447\u0451\u043d MCP-\u0441\u0435\u0440\u0432\u0435\u0440 \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445 RK Note."

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 117
    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    .line 118
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    .line 119
    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->enableLights(Z)V

    .line 120
    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 121
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    .line 122
    return-object v0
.end method

.method static ensure(Landroid/content/Context;)V
    .registers 4

    .line 41
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 43
    :try_start_4
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lrk/mcp/McpService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 44
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_15

    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_18

    .line 45
    :cond_15
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_18
    .catchall {:try_start_4 .. :try_end_18} :catchall_19

    .line 49
    :goto_18
    goto :goto_24

    .line 46
    :catchall_19
    move-exception v0

    .line 47
    const-string v1, "RKMcp"

    const-string v2, "Android refused the foreground service, serving from the plain process"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 48
    invoke-static {p0}, Lrk/mcp/McpHttpServer;->start(Landroid/content/Context;)V

    .line 50
    :goto_24
    return-void
.end method

.method static halt(Landroid/content/Context;)V
    .registers 3

    .line 54
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 55
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lrk/mcp/McpService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_f

    goto :goto_10

    .line 56
    :catchall_f
    move-exception p0

    :goto_10
    nop

    .line 57
    return-void
.end method

.method private icon()I
    .registers 5

    .line 127
    invoke-virtual {p0}, Lrk/mcp/McpService;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    invoke-virtual {p0}, Lrk/mcp/McpService;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ic_rk_mcp"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 128
    if-eqz v0, :cond_13

    goto :goto_16

    :cond_13
    const v0, 0x108007c

    :goto_16
    return v0
.end method

.method private static pendingFlags()I
    .registers 2

    .line 132
    nop

    .line 133
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_a

    const/high16 v0, 0xc000000

    goto :goto_c

    :cond_a
    const/high16 v0, 0x8000000

    .line 134
    :goto_c
    return v0
.end method

.method static running()Z
    .registers 1

    .line 33
    sget-boolean v0, Lrk/mcp/McpService;->running:Z

    return v0
.end method

.method private show()V
    .registers 6

    .line 91
    :try_start_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lrk/mcp/McpService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 92
    const/16 v1, 0x1a

    if-eqz v0, :cond_17

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v2, v1, :cond_17

    invoke-direct {p0}, Lrk/mcp/McpService;->channel()Landroid/app/NotificationChannel;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 93
    :cond_17
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v1, :cond_23

    .line 94
    new-instance v0, Landroid/app/Notification$Builder;

    const-string v1, "rk_mcp_server"

    invoke-direct {v0, p0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_28

    .line 95
    :cond_23
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 96
    :goto_28
    invoke-direct {p0}, Lrk/mcp/McpService;->icon()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    const-string v2, "MCP-\u0441\u0435\u0440\u0432\u0435\u0440 \u0430\u043a\u0442\u0438\u0432\u0435\u043d"

    .line 97
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    const-string v2, "\u0410\u0441\u0441\u0438\u0441\u0442\u0435\u043d\u0442 devx \u0447\u0438\u0442\u0430\u0435\u0442 \u0440\u0430\u0441\u043f\u0438\u0441\u0430\u043d\u0438\u0435 \u0438 \u0414\u0417 \u00b7 127.0.0.1:47822"

    .line 98
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 99
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 100
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 101
    const/4 v3, -0x1

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setPriority(I)Landroid/app/Notification$Builder;

    move-result-object v1

    const-string v4, "service"

    .line 102
    invoke-virtual {v1, v4}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 103
    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    .line 104
    invoke-virtual {p0}, Lrk/mcp/McpService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Lrk/mcp/McpService;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 105
    if-eqz v1, :cond_6d

    invoke-static {}, Lrk/mcp/McpService;->pendingFlags()I

    move-result v3

    invoke-static {p0, v2, v1, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 106
    :cond_6d
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    .line 107
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    const v3, 0xbace

    if-lt v1, v2, :cond_80

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {p0, v3, v0, v1}, Lrk/mcp/McpService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_83

    .line 108
    :cond_80
    invoke-virtual {p0, v3, v0}, Lrk/mcp/McpService;->startForeground(ILandroid/app/Notification;)V
    :try_end_83
    .catchall {:try_start_0 .. :try_end_83} :catchall_84

    .line 111
    :goto_83
    goto :goto_8c

    .line 109
    :catchall_84
    move-exception v0

    .line 110
    const-string v1, "RKMcp"

    const-string v2, "Could not show the MCP notification"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 112
    :goto_8c
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    .line 85
    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .registers 2

    .line 60
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 61
    const/4 v0, 0x1

    sput-boolean v0, Lrk/mcp/McpService;->running:Z

    .line 62
    invoke-direct {p0}, Lrk/mcp/McpService;->show()V

    .line 63
    invoke-virtual {p0}, Lrk/mcp/McpService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lrk/mcp/McpHttpServer;->start(Landroid/content/Context;)V

    .line 64
    return-void
.end method

.method public onDestroy()V
    .registers 2

    .line 80
    const/4 v0, 0x0

    sput-boolean v0, Lrk/mcp/McpService;->running:Z

    .line 81
    invoke-static {}, Lrk/mcp/McpHttpServer;->stop()V

    .line 82
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 83
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 4

    .line 67
    const/4 p1, 0x1

    sput-boolean p1, Lrk/mcp/McpService;->running:Z

    .line 68
    invoke-direct {p0}, Lrk/mcp/McpService;->show()V

    .line 69
    invoke-virtual {p0}, Lrk/mcp/McpService;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lrk/mcp/McpHttpServer;->start(Landroid/content/Context;)V

    .line 70
    return p1
.end method

.method public onTaskRemoved(Landroid/content/Intent;)V
    .registers 3

    .line 75
    invoke-super {p0, p1}, Landroid/app/Service;->onTaskRemoved(Landroid/content/Intent;)V

    .line 76
    const-string p1, "RKMcp"

    const-string v0, "Task removed, the MCP server keeps running"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    return-void
.end method
