Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371929;
	b=nCn3dZJqlptczlaDmkI1ONXbNTPPNSBMRIlJ4M5B8wj6pMRb/yO7MF9xQQ6VfwLmzTgJ
	 i06xSKTpcRn9Dzwst70GbzqvKkSE884ZZBHAHtrq9xwCwtDUQPnJnvasXO4tQFarnhCBV
	 QSg9K+6UIXzrvWBDTHwe2FcWGX9LMGor5yY80trcF9f0uGsa6L+jN0iwOpFH+EJyz0flb
	 ZvdvXJzJvDu6FK8FbFlwR9cI/Wczy0NwSZwBEFGpwk6b4E75u8Y9DZ7ytXjJbqbjOv9t3
	 ID4JiJd8Z5NcAhEUb7AyOKQzp+vXpSksZXC2nxiuBtcCvo2r6uxwfhkQhiFuXmfLHBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+gkDwb7PISvepgr9YROxPIbYVdyrD6XmHugiIEPdo8I=;
	b=hQiRIsfQYb0lSKLc1c9AmeDDqpJtVv+Xtj91JYR8iBq8OMpbsxc3OZ4BIclS+ldOd4ko
	 zr2F73jU0PyjsWy/SAdbkW+eApyfymmy2BaM7X72+PfW7G2zzQvCgIM9LMYjcHHhzbWpb
	 x+tNYiFTCYXojzGGKoZ+sOUUid7m8oU+j0c4UNCjA9aQoIc18bOu5O0hVNmdDXPqp3439
	 irhEQGuWU2dtJKpCmsDWXoTBKuoZkmWsyZCTdIixrd6SLW2xuPYYQ2Jor+7Er0BKSGSQm
	 ijUINd0CfWHvSH2IypNyJI3iCzqckXi6rrlUWBl9OuYpGWoGYhw7CdjGgu+CtE82iJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DevcqWJh;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C57F2606A33C
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 21:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C57F2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DevcqWJh
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3a79f3793so1113742e87.3
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 13:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797371927; x=1797976727; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+gkDwb7PISvepgr9YROxPIbYVdyrD6XmHugiIEPdo8I=;
        b=DevcqWJhRmBNwt7CH+lKZ/wl7SACvgjT6I1g0amVnl14N22R5p8KEqWuOQ4kFIuE+H
         MsyINam+ZkdJQNXJyQSRItl9RVhtyoLdc6lZS+pg/l8zRYop7QEwyIXFZKlgG2nnOD/0
         V9e2bvgVCP5xcoElbu2YHlqCgmbHNUgsFsrlDrsw7fDjWwm4zqDrdhRy5avOQ9Ad5pjm
         M0i4krWOFKQGMfAeW+OtpiwE0V8nArGSMvj1iYbdev8VBqrjvlEhL8YmJC1o0JXo1Sl2
         qxrxuTrJC6dK/xLtq4KC00OhwxJ3Rs16Vqe3hkRYd2ojS0bOigkIAsnURemmHjEaymj/
         8nIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371927; x=1797976727;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+gkDwb7PISvepgr9YROxPIbYVdyrD6XmHugiIEPdo8I=;
        b=CgN2MhpTA1wEBsrtkdR7DGgI7fBjZ1rz5lAO0RNKT+C0fqmri2dlyAYuRAoGLtzqqD
         NGFBDoIWdMF1+L9UZxRpJVLbbYyG0sj13/ygSHUPGQEJEatOH0pDyFMY4cmSHw7A6dEW
         g0DOV12PbfwdMBs3XPRA6NIPCYh7mhuohbujLA4ExT7tZrWrKa92mwxeFCHzfcLGYb9b
         8p1eD6Agvoo1oazqeDxyblxVbxIAhzcfgja79fjM938+HWQQVzrlFJvPShtZaK9eDxhp
         h36wx/vuTMLYmUNGTfO7OulwL6q/WNYWpf4Xy/kAaHB/mjaEs5xRf1VAZgKuQ56zXAmR
         ZZIQ==
X-Forwarded-Encrypted: i=1; AL+hErEnPMogCwFNeGf/XKBCSXy7vlwfcW3tYP07AbY6J5EfSePw87CZAVuMuO7uxRjVPYe1yJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXxwP2FCpXk3ZyP0+AUmq/B2OGYPzIqjvAQkCGEtGyyFxlMKBn
	6PQpUhBCMe6371R4SgqNbGsVlhpuoCUKxPcMkT1+Pf6c5nm8fycDHGmN
X-Gm-Gg: AZFdTZfxjOLIT7pIeo7azHmxyFSiDv5+EKCYeEBrVZ8K7tiy0NoZb2+SlBJfc/cpOxJ
	aUx1kX1rslJZi3hJuUjijM+j3Ud8y9tYeLzXKNQI7OZPKweup3CvyI6mtAZYe4tnCHrB24esWGp
	zJnCXGXkRhivjS/X4mICrgj38F1IMSpVZ37S5z7QkDME5wP4AzouSlDqiB+SuadICDsFhLBrSu6
	5WGTN638JixFBFYvE0dSYKqjSOUfnR+56UAolAS0XTi6nwoAJmWTwXt58r4rmb83NXcIIBRq8ER
	pWETGJlzz2nhhJR+luoze2M9Advwe2sFLeMmC+pgRkQJGl7AkdnLS9tsgtbasSvWD210Nk+hzn1
	i6d6nq/M+RLmDc0AI0cQxIaY3eVJeeaHY9MWSTBm8zUv41BHYYjS/IovDwUp+dl31m91HIRV55c
	GFIxVDr0cpwzksQGIEIqSDE3j4x3cAoiN/bqIkHCwZJw6Gj3QqqqkFpY3VlQElz7PMjzcvpKk66
	rWLwCoKcP5zmK31E5+lfZeCQv4jyltItQxncmMZfu+hP1+YwDcpxt5bre9A48HONPgNjH5wq+J8
	IzQ8AXPgynKGYYoe9BDWmdf9caht7YJu5hw1AhRbXFrk1pcObXDucOLK8zxKJvmMsZqy+aJXUNi
	7lIlBFeFHxLxERKHyaIsPgg==
X-Received: by 2002:a05:6512:838b:b0:5b8:9ee1:10fd with SMTP id 2adb3069b0e04-5c54bee07c7mr105657e87.32.1797371926888;
        Tue, 15 Dec 2026 13:58:46 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9def7e4c7sm1245611fa.36.2026.12.15.13.58.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 13:58:45 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Odin Bjerke <od.bjerke@gmail.com>,
	bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiri Olsa <jolsa@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>
Subject: [PATCH bpf-next 2/3] bpf: Remove inherited uprobe_multi breakpoints outside the target
Date: Tue, 15 Dec 2026 22:58:34 +0100
Message-ID: <20261215215837.43356-3-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261215215837.43356-1-od.bjerke@gmail.com>
References: <20261215215837.43356-1-od.bjerke@gmail.com>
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

A uprobe_multi link with a pid installs its breakpoints in the target
only, but a child forked from the target inherits them. The program
never runs in the child, as uprobe_prog_run() checks the thread group,
yet the child traps at every hit for as long as it runs.

UPROBE_HANDLER_REMOVE exists for this, and perf has returned it when its
filter rejects current->mm since commit f42d24a1d20d ("uprobes/perf:
Teach trace_uprobe/perf code to use UPROBE_HANDLER_REMOVE"). Do the
same, so the child removes the breakpoint at its first hit, unless
another consumer still wants it. Programs see no difference, as they
never ran in the child.

The target must keep its breakpoints, so this relies on the filter
accepting its mm, which the previous patch fixes for when the thread
group leader has exited. A vfork() child shares that mm, and keeps the
breakpoint too.

The filter now also runs at each hit in the target. That's one
iteration under rcu_read_lock(), unless the leader has exited.

Suggested-by: Jiri Olsa <jolsa@kernel.org>
Link: https://lore.kernel.org/all/ahNzlAfUnymDDGOR@krava/
Signed-off-by: Odin Bjerke <od.bjerke@gmail.com>
---
 kernel/trace/bpf_trace.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index a098307c63e1..1cf56dce128e 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -3225,6 +3225,14 @@ uprobe_multi_link_handler(struct uprobe_consumer *con, struct pt_regs *regs,
 	int ret;
 
 	uprobe = container_of(con, struct bpf_uprobe, consumer);
+	/*
+	 * A child forked from the target inherits the breakpoint, but the
+	 * program never runs there. It's a pointless trap, and we should
+	 * have it removed.
+	 */
+	if (uprobe->link->task && !uprobe_multi_link_filter(con, current->mm))
+		return UPROBE_HANDLER_REMOVE;
+
 	ret = uprobe_prog_run(uprobe, instruction_pointer(regs), regs, false, data);
 	if (uprobe->session)
 		return ret ? UPROBE_HANDLER_IGNORE : 0;
-- 
2.50.1 (Apple Git-155)

