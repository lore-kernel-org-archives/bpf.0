Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798333443;
	b=rr7deVBqMo6S/qUn2+wYTdEtlf+VhoU44YZb+7ptNZZ3eE0piGQ067jxAxkbefzCO3IV
	 CguY5fnvYSuYWySluxnUpyXlE4+m0AQJTOr4fvXK+lGSMgKn7fXSWgRofLBwZPm/OifHl
	 RSCBehbQiBifbZVIwZjk7zCDxDuoKTT40jPfWvBAt8WrUTeE7UZAyHm7Hb8ki1OKfNmVE
	 rPp4zQHllO8hySW+0/J9SmMY+TUXXSTuBukOkYFtZ9L00pN/UBeyrc5PkrsnH5P/wRuey
	 5/1/YJ7VY/AeEZK3S66T9258wS0p7jeyLlTCmXioJOL9b6XeGtFOL5i8XFv4iBF0nbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798333443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nI1mkiwTC2qOKP6mfbatW/Nuw8vTTeQUDiDaJb36gF4=;
	b=Jom3lKkDMEs5IxPhYMqQXn7fzcK5TNqakTKDx4AWXcOx5b76KXscM9EPhmDk4ptN91T4
	 Ny5uzWpTeMixQ9vWK1tXaBhc2FuIVnoLqkWMZaw5ljAghYr891NqpXPFzu/QLWJEhvaRU
	 8KA3bDwsc+us2ZSCzGUt87/5dip31fetM+CBl2ON/dYlyDxm5JqauaZl0iC2j8YTyxfJx
	 Y4T1jOk6HLB7nIRllPQ1/U7NDfwNPlUmihUwLRRpDQ/fFaEbK1ouR9aH+0W2VwrcqGz+9
	 U19+dZaqH5iDS+tdyuhODMo63J4qtX2/secWSXAMTgDQSlZmQm55owIECGkc2FfjQew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Y/j0i9Q5";
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45145606A338
	for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 01:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45145606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y/j0i9Q5
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1aefd1bf74aso4144569c88.1
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 17:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798333442; x=1798938242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nI1mkiwTC2qOKP6mfbatW/Nuw8vTTeQUDiDaJb36gF4=;
        b=Y/j0i9Q51CoFT6FVgqXr+hTGT/3U+LPVQoL5foY1b5B3cvdN0nTAvA6+a1hh+0Z4Wt
         ZVzy3KWMkS5O/51ZQhGdqoFRkR0/5IUcCiQ9FeY8/83qclysbJF/8mLP4R9GFlElBmDP
         oRDGr3/PjMZT3kWo5grVy8C58KLoh5KXG51GWyLPey2DHnAC1V2Az72kKWFkrGRvVGgj
         2AiCyBXRwppXNVcYuu8z527AFyqsVCkkhL9T1E6GHyYcpPO2QLLyNCDAYyHonm4UgBLI
         h3ihQWAromWo5hKPDSwx3E/5uO9Se5D8OOegT7trvoBAbgQJfqUwdeLZ+QirU5l7eLSd
         l03w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798333442; x=1798938242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nI1mkiwTC2qOKP6mfbatW/Nuw8vTTeQUDiDaJb36gF4=;
        b=b39z72JvmR9RzPPU90tEq8X2oHXVp1kpuDCbwa9DWcsSlpkXitpRCgJbeYmcSsW31I
         p4gMFl67m6gSipcWMDzd9qesyTrh//5QoRdA4awUWcF/VSEsO1+1q38319CyUcvL9Wo2
         chHASuIYE7ixXUbJvrYzFU/PQX4Bv8UMiiSc9h96Hw7YqKcjy9A2E8ZdAkgWEbvpOR+0
         +Hoi5BPK07NCeAS1eoH3hqm2FD+mE4RA0VY6xUg+6dh0WGxETnm8j9jS14qmCAI9NuoI
         cJHL1C1IwJ4YayjhNVCLU/32fIR8oGH4i+Xe4kyLWjdw/ZK76103RU0tGoIYyENFWCIn
         giUg==
X-Forwarded-Encrypted: i=1; AL+hErEAXtlbCqL+wDBBHPeTptB+EcWAKeIk8vcrI6kW+gsLjmfw+ofgz+b0mcpA8yLgWy/IMLE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkWGftKKBlljGQWyiy+Z37DpW5yr2wB396T6Fau3l6rd75g+bn
	pdXEOEidD0KLxLH/Lzgxgb74c7tKQmpgQqBhOF+nsSuCA3Ek7HDao4fq
X-Gm-Gg: AZFdTZdbOPh+M7zL6tL42csbyfpq0rTrsG6fzNohq8HxguPmcV0vPFlE245Tk5vipFe
	0AZUC8SpBCmTIbGtEzmUVNcRks4G3IeE0C3aZFbD6i+a76EDCOaWitYwY2ALWBC8Zfr8+g1EchY
	THyih+kCAr1ubFF2AvjqtjLs7Fdqj6gdys3of/ySWGZsu8o8m6PlFzzr9WanwOi4prdjsoVJAOS
	38Xj1SCj8fobO5VbiI+h8yxEBnhFdnY+EuYeOTfSwnh+goXrXH9xYUxpzGW7Barq2kIu1m8xSGQ
	PvVOwjumbMwc7OEK4GEkwkbHdmfnmOOOQC2Lv0AC3Frri7klD6xBthHJv0QIaI6909ZmmO8C6+X
	u4HCt3Rq2fwT9ppo50KPrH48wazYGygycUXD9OyEFpUj0EtVQs7ps4GoLGLiHFTvf1/sEXfqtKX
	IyaopKL5xenT+l+V47Ez9WSeXI3Pco+Hl1NCs4QOVME/aj+8W2pu0mhBi0P0h11qQ08NJ7sge/f
	xN9wzesx99dZI8V2iTEEyv71gdv/Nxk31A4SSQOnUoAkvMAze5xiYIAR3ap92PkvckKsxFfm8n6
	G1qWMvw2fk4Wh49Cwk+TgBrjloUgymwR3JrcjPvk4wBjVLcQ5Zl9HZoAdexIEuqL9MDzx9OrG14
	j56y8QxiZgtzAJm5n3XO9zrCk4IePkZY34suP
X-Received: by 2002:a05:7022:296:10b0:1b7:ab79:3321 with SMTP id a92af1059eb24-1c8b6996b99mr16722011c88.9.1798333442329;
        Sat, 26 Dec 2026 17:04:02 -0800 (PST)
Received: from MacBookAir.net ([2603:8000:bb00:6468:295c:251:151c:e556])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm77334295c88.8.2026.12.26.17.04.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 17:04:02 -0800 (PST)
From: Mahdi Alizadeh <alizademhdi@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: Justin Suess <utilityemal77@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Josh Don <joshdon@google.com>,
	Barret Rhoden <brho@google.com>,
	Hao Luo <haoluo@google.com>,
	Tao Cui <cui.tao@linux.dev>,
	sched-ext@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] tools/sched_ext: scx_flatcg: Document the sync wakeup stall
Date: Sat, 26 Dec 2026 17:03:56 -0800
Message-ID: <20261227010357.231-2-alizademhdi@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261227010357.231-1-alizademhdi@gmail.com>
References: <20261227010357.231-1-alizademhdi@gmail.com>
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

On an SCX_WAKE_SYNC wakeup, scx_bpf_select_cpu_dfl() can return the
waker's CPU with @is_idle set while the waker is still running there,
and fcg_select_cpu() then inserts the wakee into that CPU's local DSQ.
Two tasks that wake each other through a pipe can keep the local DSQ
occupied, so the CPU doesn't call ops.dispatch(), and a task in
FALLBACK_DSQ or a cgroup's DSQ that may only run on that CPU waits. On
Linux 7.3, a thread pinned to such a CPU and sleeping 1 ms in a loop was
up to 0.57 s late.

flatcg is an example scheduler and is meant to show sync wakeups, so
keep the behavior, as for scx_simple and scx_sdt, and describe the
limitation next to the local insert.

Signed-off-by: Mahdi Alizadeh <alizademhdi@gmail.com>
---
 tools/sched_ext/scx_flatcg.bpf.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tools/sched_ext/scx_flatcg.bpf.c b/tools/sched_ext/scx_flatcg.bpf.c
index 1d168d4..9849306 100644
--- a/tools/sched_ext/scx_flatcg.bpf.c
+++ b/tools/sched_ext/scx_flatcg.bpf.c
@@ -327,6 +327,13 @@ s32 BPF_STRUCT_OPS(fcg_select_cpu, struct task_struct *p, s32 prev_cpu, u64 wake
 	 * If select_cpu_dfl() is recommending local enqueue, the target CPU is
 	 * idle. Follow it and charge the cgroup later in fcg_stopping() after
 	 * the fact.
+	 *
+	 * On an SCX_WAKE_SYNC wakeup, the target can also be the waker's CPU
+	 * while the waker is still running there. Two tasks waking each other
+	 * can then keep that CPU's local DSQ occupied, so that the CPU doesn't
+	 * call ops.dispatch(), and a task in FALLBACK_DSQ or a cgroup's DSQ
+	 * that may only run on that CPU can wait for a long time. A real
+	 * scheduler that does sync wakeups needs to keep track of such tasks.
 	 */
 	if (is_idle) {
 		set_bypassed_at(p, taskc);
