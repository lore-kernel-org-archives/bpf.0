Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792209;
	b=YaXKBRfFvx75Uc+6AGT/4xJw8UOETo9oiY12ip8yAQzQIloCGjDN3WucYUxxBVSeeBvC
	 6Lqdib6SlaG6AzuUyf034ETlnerOJ2N8vE73ojxuEIAkQ3nA6SDnllSRUBx2XNISY7YXi
	 1qK9PhmHjtMcvf2lY++uZnWO2qqKdz4BGgz4Y3q2qsV88UPyNGJCfKZ8pBC11ukTRl2Hc
	 pA+k2o5otWu7bAg6fAuN2DQPflBI0/KolaWSdHS7sX6m4YqFVHW8Knc1wiQaariRUkemU
	 Qpw+uyCr08TUq5uhUqfFkPABjvEZRT8JlMzpA89MlFlsOrqd8baSCfZqcKaUl5iAY/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GQ1mBz1g8SmAouCpn/yCMMpvP7v7AgPLSrCI56CI6Pc=;
	b=Wbh28daZPNFLFNfwdvSs9xSF0/Dk9A4nCmr2wkaSjjtBFnzz9//ZzNiy1+fFHyQmye/Y
	 XynZK4u0V/8nnzgzFSXaV8hmqaLYbOZ/m18fdX+39wftm1OhwGRyAEclkVCgzwrQFU/cE
	 FEqFY6RNGrTpNrvLV8FatuY/KA4r3DCqLANygC+JCgH6RZJYs3VBVFCHAk3jm8jU8pOPM
	 qQNDmuXebwAhN9ZqhPxlctdUjeMh8Wgt+x6fMr9UZIZOUOvHGg68Ep7OPYT/FBJV8NAQd
	 sFX+T6Ax23Z7oRooacRAonL+9+l94214tEg1r7TwTh1xkUlJOtGjKJyMLexnCULWeuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LkFK/FAT";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84029606A687
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 08:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84029606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LkFK/FAT
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso34654545e9.3
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 00:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798792208; x=1799397008; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GQ1mBz1g8SmAouCpn/yCMMpvP7v7AgPLSrCI56CI6Pc=;
        b=LkFK/FAToLBrrSqOE3DVLNRbJTdCRGO/jjrpsXPBbxvNmZNHqTe93xki3D3XQmPhro
         oMx95CTq1v8TkbJnyPyP/Ipbud2XkyYztacgGaG0vWYCQ0XAEJNsRIm81R6qvy27jdKn
         9Bm383foTANkwE4S8AnltAHKmwBT/rddVSw1r94TBnXCeB499Yv9/ZTX4t+kpyubnVfW
         a1GDrYrl5IaomDCWDBcImqBF3VYe73+oBT0+ccajYAmq/Jq3Rjlb6bu0OP4LntIBQUJu
         9YL05GzmPIxfPRPe+Uz7LsOzb67VAvIGM29sOqcUPvXYXkDmX8qGQBbYoACgfbf7cwYp
         0w7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798792208; x=1799397008;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GQ1mBz1g8SmAouCpn/yCMMpvP7v7AgPLSrCI56CI6Pc=;
        b=sgyEMGlWsBrpZqjYm5E7wF9xBBm88ZMTaQBhbB2AXYz6Z5VWZnb6+s/StCpBf0Mmml
         F6YlgUzFBbYBUNyV1zmaowpqsftvYhWWgpXdQ7oKql5n7pza8psCasc2XCf8K149oLCt
         pni9R6ML/mNrP3CDrpNxxUyAJ0T6z8BMXgeG61jQkikf+Uhv+QVCR5k0ZpyuNJ2muiGq
         MNXkeBgDoGd9TbMNybeVTQsWEwb1XalQR15JWHE5woRxmtS7EoLbQpqeMoECHEbgPty3
         G1dK4NyS2dnIxz4+e0iYf2jjmrbAz+IsXLLDgG9nADxsZ2W63ps8oNuhjqEToXFG6g9k
         WNFg==
X-Forwarded-Encrypted: i=1; AL+hErGg67WybFE0+cbSFkc3/33B9urOyY39AdsmD0yU52oLAnCY4C3BnQuR9yR37ZD5pvanU6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uE374mTH9xYImqV5+2SxLBN3VBcjpJ5polIvtzGwzqqlBxwgg6u
	B/FqfzATkxjvl/Zg9xkLU9iiJs/K5sX2mHSMgpr+kioje85lI6Ja2o7h
X-Gm-Gg: AZFdTZdZytaW7WpSLBCLwWF+wtJFJ9Y/s9DWyJKFH72imNwUp5BA7GlF5cIy9wTGV0E
	C8884LwTqIxNlKMqXKSXdCi0RgMJuX/obPv5CuMZfUo2PwoTuXFgBlvFkT93WN74KwkkYheyhli
	PZYp4VCQe4PnsvHQIuDW2fF3nDR+QrSoiG8Zy7ZoELfrAr736VMmglIU2qx5CDmb4SQh/TBw18T
	Un+mNp4oml6z/UTYKJRymrtl/f3OBlyH1Q0FGnAWf1vDc1Vk5Gu93Ap7XBNl5eoBtWqAJ4BfRdQ
	B3nVRDj7godlR4VGMoIz95u60+rIfWa6HFwsc9zNd1eh9qroS/wJ66tfAFCBWxG7abW4zi2mTUs
	yW+HHXMjsCj0Rh9nlYeF+M0vymr++m+oFvwlGBfkID6y8xQeDGDJlnFr/hA69NJnXbPGLxrf73t
	SlaKNeip7VHwowN98afBhw7hI7i34BW6a6y7nwTJKrjmA1EbCL676K7OgZDTDeg6wrqHcNY+Ryi
	2+foU8MJgPx+V2HI90efc3VbkR41u689OeOOXNQ9jm7TtmiE+ET9F+GATfbSpUbT8nuLjrdbWst
	M4qOkt4rzXBKbv8Cjr2ch/GFg8KLv6EcrJ/MkGwWdvCwffwdiAhBhfh2gUZ3N27eMcH5C2lEyrH
	fBvbAf3f1M2d1X5zQSgNAbrPZ5ERve2Wxuj0nOFwD59vSo6QrmXvYUCGiU7ZcTboHpSU41+l4OG
	I=
X-Received: by 2002:a05:600c:1d20:b0:4bd:c375:cc13 with SMTP id 5b1f17b1804b1-4bdcf8b8af8mr483892695e9.27.1798792207533;
        Fri, 01 Jan 2027 00:30:07 -0800 (PST)
Received: from Developer ([216.234.217.192])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm74480260f8f.38.2027.01.01.00.30.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:30:05 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Song Liu <song@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	live-patching@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: [PATCH 6.1.y] ftrace: Fix BPF fexit with livepatch
Date: Fri,  1 Jan 2027 10:29:57 +0200
Message-ID: <20270101082957.105780-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Song Liu <song@kernel.org>

commit 56b3c85e153b84f27e6cff39623ba40a1ad299d3 upstream.

When livepatch is attached to the same function as bpf trampoline with
a fexit program, bpf trampoline code calls register_ftrace_direct()
twice. The first time will fail with -EAGAIN, and the second time it
will succeed. This requires register_ftrace_direct() to unregister
the address on the first attempt. Otherwise, the bpf trampoline cannot
attach. Here is an easy way to reproduce this issue:

  insmod samples/livepatch/livepatch-sample.ko
  bpftrace -e 'fexit:cmdline_proc_show {}'
  ERROR: Unable to attach probe: fexit:vmlinux:cmdline_proc_show...

Fix this by cleaning up the hash when register_ftrace_function_nolock hits
errors.

Also, move the code that resets ops->func and ops->trampoline to the error
path of register_ftrace_direct(); and add a helper function reset_direct()
in register_ftrace_direct() and unregister_ftrace_direct().

Fixes: d05cb470663a ("ftrace: Fix modification of direct_function hash while in use")
Cc: stable@vger.kernel.org # v6.6+
Reported-by: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
Closes: https://lore.kernel.org/live-patching/c5058315a39d4615b333e485893345be@crowdstrike.com/
Cc: Steven Rostedt (Google) <rostedt@goodmis.org>
Cc: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Acked-and-tested-by: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
Signed-off-by: Song Liu <song@kernel.org>
Reviewed-by: Jiri Olsa <jolsa@kernel.org>
Link: https://lore.kernel.org/r/20251027175023.1521602-2-song@kernel.org
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Acked-by: Steven Rostedt (Google) <rostedt@goodmis.org>
[ Backport to 6.1.y: the functions are still called
  register_ftrace_direct_multi() and unregister_ftrace_direct_multi(), and
  the error path already calls remove_direct_functions_hash(). ]
Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>
---
Hi Greg and Sasha,

I ran into this while testing live patches on Debian 12, and I think
6.1.y is missing one half of a two-patch series.

6.1.160 picked up 3e9a18e1c3e9 ("ftrace: bpf: Fix IPMODIFY + DIRECT in
modify_ftrace_direct()"), but not the patch before it, which was only
marked for v6.6+. With just the one, attaching a BPF program to a live
patched function can turn ftrace off:

  WARNING: CPU: 1 PID: 577 at kernel/trace/ftrace.c:7660 arch_ftrace_ops_list_func+0x193/0x1d0

After that the live patch no longer does anything until the next reboot,
although sysfs still shows it as enabled.

As far as I can tell, modify_ftrace_direct_multi() can now return
-EAGAIN, and bpf_trampoline_update() then clears tr->fops->func while
the ops is still registered. This patch moves that reset into ftrace, to
the places where the ops really is no longer registered.

It is easy to reproduce with the livepatch selftest module:

  insmod test_klp_livepatch.ko
  bpftrace -e 'fentry:cmdline_proc_show { @a = count(); }' &
  bpftrace -e 'fexit:cmdline_proc_show { @b = count(); }' &
  cat /proc/cmdline       # shows the original text again

I saw it on 4 out of 4 boots with Debian's 6.1.0-59 (6.1.195). One of
them also crashed with a NULL pointer dereference in
bpf_trampoline_update() when I disabled the live patch afterwards.
Without a live patch, the same two programs were fine in 3 boots.

The latest 6.1.197 (Debian's config, cut down to the modules my VM
needs) shows the same: the live patch was lost on 4 out of 4 boots, and 3 of them also hit a NULL pointer
dereference. With this patch on top, 4 out of 4 boots were fine: no
warnings, and the live patch stayed in force the whole time.

Song, Jiri, could you please check that I got the backport right? There
are two small differences: 6.1 still has the _multi names, and it already
removes the hash entries when the registration fails, so that part of the
patch is smaller.

Thanks a lot for your time, and happy new year!

Seke

 kernel/bpf/trampoline.c |  4 ----
 kernel/trace/ftrace.c   | 19 +++++++++++++------
 2 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/kernel/bpf/trampoline.c b/kernel/bpf/trampoline.c
index b509357..bb5af4c 100644
--- a/kernel/bpf/trampoline.c
+++ b/kernel/bpf/trampoline.c
@@ -496,10 +496,6 @@ again:
 		 * BPF_TRAMP_F_SHARE_IPMODIFY is set, we can generate the
 		 * trampoline again, and retry register.
 		 */
-		/* reset fops->func and fops->trampoline for re-register */
-		tr->fops->func = NULL;
-		tr->fops->trampoline = 0;
-
 		/* reset im->image memory attr for arch_prepare_bpf_trampoline */
 		set_memory_nx((long)im->image, 1);
 		set_memory_rw((long)im->image, 1);
diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
index 2369a91..01fa120 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -5668,6 +5668,17 @@ static void remove_direct_functions_hash(struct ftrace_hash *hash, unsigned long
 	}
 }
 
+static void reset_direct(struct ftrace_ops *ops, unsigned long addr)
+{
+	struct ftrace_hash *hash = ops->func_hash->filter_hash;
+
+	remove_direct_functions_hash(hash, addr);
+
+	/* cleanup for possible another register call */
+	ops->func = NULL;
+	ops->trampoline = 0;
+}
+
 /**
  * register_ftrace_direct_multi - Call a custom trampoline directly
  * for multiple functions registered in @ops
@@ -5737,7 +5748,7 @@ int register_ftrace_direct_multi(struct ftrace_ops *ops, unsigned long addr)
 
  out_remove:
 	if (err)
-		remove_direct_functions_hash(hash, addr);
+		reset_direct(ops, addr);
 
  out_unlock:
 	mutex_unlock(&direct_mutex);
@@ -5765,7 +5776,6 @@ EXPORT_SYMBOL_GPL(register_ftrace_direct_multi);
  */
 int unregister_ftrace_direct_multi(struct ftrace_ops *ops, unsigned long addr)
 {
-	struct ftrace_hash *hash = ops->func_hash->filter_hash;
 	int err;
 
 	if (check_direct_multi(ops))
@@ -5775,12 +5785,9 @@ int unregister_ftrace_direct_multi(struct ftrace_ops *ops, unsigned long addr)
 
 	mutex_lock(&direct_mutex);
 	err = unregister_ftrace_function(ops);
-	remove_direct_functions_hash(hash, addr);
+	reset_direct(ops, addr);
 	mutex_unlock(&direct_mutex);
 
-	/* cleanup for possible another register call */
-	ops->func = NULL;
-	ops->trampoline = 0;
 	return err;
 }
 EXPORT_SYMBOL_GPL(unregister_ftrace_direct_multi);
-- 
2.51.0.windows.1

