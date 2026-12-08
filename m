Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765396;
	b=bgxG8xS1ynO+lOZIHTfAnkPUHimck/F1YTQEHKbgQHN8HIokt3vnME5fG8KSF44zgAWF
	 D5u2G3mx0UArOJj7816pAWlSqImAlOnAPwz83pEYJBT9I3maZqOxNXbwDOEci7BqO4A5u
	 NxeWvNpz3I5g8LxQ+u6iy4cnKRbhWowvtOykLr8KQet+PN1xankOdLxTaQHlC6gw3wD6U
	 Rucq6n/bTIk66KWRpzJMqZ5IeaqmfMI3EmysZ1xVhjFHyqJQsQU88wsaEOfpbvZ8cuuiw
	 ZQmD+6vVkmoVfcMw/35IYbUCAwP9faWWGfPBzlSH0NltTpnwFRxjrWGV23AVun9wKZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765396;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=aW6kzpPSqzc/0ucpd2BB9yeEfeeKnCW2S78R4UaQ85g=;
	b=gyTNh+8hwNpexrEO7x4RXaciDWn3YuKkA6q2Teyi0MS9qDWXBNXnqemVxYjoyspKN2PK
	 ADXFUfMXv6COUyNil5cnBRNC2ZwTuMpK/xz6bAul6mb+zYfJDYrO4p0Tq6Ah0vl/IOuB3
	 t6tiOCrrT3Hdi8r7oClWQCcW74TDMCLZUcbrGCfMXWNnNRi+pJ8Pv3NDTH531ks+sK70N
	 X8eirJwhUXYhgKtz+hHsOE3ujFi7RPhZtJ7/5c6fSvkg2+Pi+RMeuaPoP+/c3pvtW10C2
	 tuuO3LoVm/mvI5laXEwd5IhCI92DhS9LbuMyBafgUafXBPBCWgc2WwgjavrVjoVM5Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ew5hSrUN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB1C5606A330;
	Tue,  8 Dec 2026 21:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ew5hSrUN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3376C1F00936;
	Tue,  8 Dec 2026 21:29:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765396;
	bh=aW6kzpPSqzc/0ucpd2BB9yeEfeeKnCW2S78R4UaQ85g=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=Ew5hSrUNnYIJhRjKWtnzMlRAN2X0mTWaocrZSxkfzVLPm0oMP1lWUGZVVIT6tYz8b
	 n5Rvi5ri2LVERNoX+kf553rCTO+MJsD67bJcCCIqQ3q/fmZkiJ7gwOw04TVj1/J/w6
	 +vKpeOJh2HXmPE/oa8XD3m7mRX5eiMc9g8hisPtAAcMh8UdqW24Rqy3xQAkx163IRF
	 x9rwv329Is+5vg7IooKA8xk5ok1+0kQ0q0Z8YWW/vZN/qHBlEmTRHUNASjCOkq02Mm
	 WykXj77QhEc8zO0hoF8cWyPKbOW1fsOXAcSORbaLkY5ZEBNqCnxVKlBKF+llJ3e7/6
	 +wOMBRMSp69oQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id BD5D1780043;
	Tue,  8 Dec 2026 16:29:55 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 16:29:55 -0500
X-ME-Sender: <xms:03YYawc1JabzkyyO_Ha_oFq7XmavJx35-ef2oLymMlPQRRxpxqlC0w>
    <xme:03YYa9CxfvsKQ6iVAHOuLS-YyNo4-AHtubHHqd61ahkWPDazroeacmX5hTKz80QtA
    cghAtOgU-bGQv-CBQx_4OoHJLb6lSlXD0x9ZK31BIC5G18DfexEbEw>
X-ME-Proxy-Cause: dmFkZTFEylaQ8g0XRlM9zDFMjKewDB576g7scnXouO4jgwsW/uFBMJYqNiQszrrnVEgYeP
    rJcnI0+nRdUtGlkehfHkcW1nFrF7OSWIu/ASSBYSBIRsC/mERt3SiJQEpVceDHd7r23CrE
    QgFfRpwx8ETXV+s2mqHeVZW8ESVockA/pfl8W9mGeMcrKy/uVynLNBGb9tp2MzHRARqlb3
    n4hlLTo5eBcQUOfjuOz16SNxrEtEHL5WE9vny/osT3NpcojLXVeBXZdBjhS0syGXbdB4/y
    UIxRHJpRLKlfwi7arPGYfB32lx+kaiHNSFvZB9DOw0oFZOodrlLIo5lDZwHllGdUlGRGgd
    kUi1+QNMikcRjvHUF9d4/eCtlF6sIMSaeAwlgx7tVnQu7AuUd4EuL5KPrChvKmJd3zAWY4
    ipNzrzxbF20nGlLH55ZeBvcbGK+xJE+OA2hMUX4KbiE4XM1GfFWmjSl9TyuOz0zhHlfq2V
    x8OU5Y5vubkOsKvQZyBTWbtZ769VkAjFO6kVSqOJvgS8NIWf4EDpQaXxIXJy2UrzxbBPUx
    H/Waew3EQpre1Rk69djxJSJeu1EXxXGi+S3O1STslA7KpIUAz4eDb4tqQSxNE2Girq+RZm
    5B7gL0cpURlR6TTlB+u/YdmJg5wJTePN76tj79aoA8D2Y7FXVHObmPo4q/Jw
X-ME-Proxy: <xmx:03YYa2lEonRMPWQYzmxjQQaKsW8lfKZyGPndZz6LvMjAxzwO7JvBfQ>
    <xmx:03YYa5SIopB4m3nYGCDY9tQWdnw_HOm4QtGrAhTHrWoW3jVCX7wxBw>
    <xmx:03YYazVFSiwAu9MZCLcdBfa7BaBKZ93TE6xOWcSspaCDlDsN3wDDYw>
    <xmx:03YYa3tES7FpPmv7ipGhz9d2OUhDmLYWtv-DT6MhjdM2QQiW2j4LCw>
    <xmx:03YYa7P2QBDa1UIqw0cyHxVeyzYJOtU5cx7GcozQjD60Oyr7XGKuK6z_>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 8EC8DF60088; Tue,  8 Dec 2026 16:29:55 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AQTuYwOhV_MN
Date: Tue, 08 Dec 2026 16:29:35 -0500
From: "Chris Mason" <mason@kernel.org>
To: rostedt@goodmis.org, mhiramat@kernel.org, petr.pavlu@suse.com,
 linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, mcgrof@kernel.org, da.gomez@kernel.org,
 samitolvanen@google.com, atomlin@atomlin.com, jolsa@kernel.org,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 mjambigi@linux.ibm.com, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <20261208005001.15208-3-mason@kernel.org>
In-Reply-To: <20261208005001.15208-1-mason@kernel.org>
References: <20261208005001.15208-1-mason@kernel.org>
Subject: [PATCH v3 2/4] module: Move strong_try_module_get() to module.h
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

This is a prep patch that allows us to call strong_try_module_get() from
tracing code.

The later commit "tracing: Reject event references on coming modules"
uses it to refuse references to modules that are still loading.

Signed-off-by: Chris Mason <mason@kernel.org>
---
 include/linux/module.h | 31 +++++++++++++++++++++++++++++++
 kernel/module/main.c   | 18 ------------------
 2 files changed, 31 insertions(+), 18 deletions(-)

diff --git a/include/linux/module.h b/include/linux/module.h
index 76f4f35964773..aa5d6b697633a 100644
--- a/include/linux/module.h
+++ b/include/linux/module.h
@@ -734,6 +734,32 @@ static inline void __module_get(struct module *module)
 
 #endif /* CONFIG_MODULE_UNLOAD */
 
+/**
+ * strong_try_module_get() - take a reference to a module that has loaded
+ * @mod: the module, or NULL for built-in code
+ *
+ * Unlike try_module_get(), this fails while @mod is still loading, because a
+ * failed load frees the module despite references.
+ *
+ * The caller must keep @mod from being freed during the call.
+ *
+ * Return: 0 on success, -EBUSY if @mod is in MODULE_STATE_COMING, -ENOENT
+ *         otherwise.
+ */
+static __always_inline int strong_try_module_get(struct module *mod)
+{
+	if (mod && mod->state == MODULE_STATE_COMING)
+		return -EBUSY;
+	/* try_module_get() accepts MODULE_STATE_UNFORMED */
+	if (mod && mod->state != MODULE_STATE_LIVE)
+		return -ENOENT;
+	/* With __always_inline, the module_get trace event shows our caller */
+	if (try_module_get(mod))
+		return 0;
+	else
+		return -ENOENT;
+}
+
 /* This is a #define so the string doesn't get put in every .o file */
 #define module_name(mod)			\
 ({						\
@@ -840,6 +866,11 @@ static inline bool try_module_get(struct module *module)
 	return true;
 }
 
+static inline int strong_try_module_get(struct module *mod)
+{
+	return 0;
+}
+
 static inline void module_put(struct module *module)
 {
 }
diff --git a/kernel/module/main.c b/kernel/module/main.c
index 56eb3683349e2..93125ce5d20e4 100644
--- a/kernel/module/main.c
+++ b/kernel/module/main.c
@@ -176,24 +176,6 @@ int unregister_module_notifier(struct notifier_block *nb)
 }
 EXPORT_SYMBOL(unregister_module_notifier);
 
-/*
- * We require a truly strong try_module_get(): 0 means success.
- * Otherwise an error is returned due to ongoing or failed
- * initialization etc.
- */
-static inline int strong_try_module_get(struct module *mod)
-{
-	if (mod && mod->state == MODULE_STATE_COMING)
-		return -EBUSY;
-	/* try_module_get() accepts MODULE_STATE_UNFORMED */
-	if (mod && mod->state != MODULE_STATE_LIVE)
-		return -ENOENT;
-	if (try_module_get(mod))
-		return 0;
-	else
-		return -ENOENT;
-}
-
 /**
  * add_taint_module: add a taint flag if not already set for a specific module
  * @mod: pointer to the module that caused the problem

